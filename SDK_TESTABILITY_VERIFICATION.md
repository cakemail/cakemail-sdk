# SDK Testability Verification

## Current Status: ✅ SDK Already Supports Lazy Authentication

The SDK **already implements lazy authentication** and should be fully testable with HTTP mocking tools like `nock`.

### How It Works

1. **Constructor**: Does NOT trigger authentication
   - Only initializes TokenManager, HttpClient, and resource clients
   - No network requests are made

2. **First API Call**: Triggers authentication lazily
   - When `client.campaigns.list()` is called
   - HTTP client intercepts the request
   - Calls `TOKEN_MANAGER.getValidToken()`
   - Token Manager authenticates only if no valid token exists

### Example Test (Should Work)

```typescript
import { describe, it, expect, beforeEach } from 'vitest';
import nock from 'nock';
import { CakemailClient } from '@cakemail-org/cakemail-sdk';

describe('SDK with nock', () => {
  beforeEach(() => {
    // Mock the OAuth2 token endpoint
    nock('https://api.cakemail.dev')
      .post('/token')  // Note: endpoint is /token not /oauth/token
      .reply(200, {
        access_token: 'mock-access-token',
        refresh_token: 'mock-refresh-token',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write'
      });

    // Mock a campaigns endpoint
    nock('https://api.cakemail.dev')
      .get('/campaigns')
      .reply(200, {
        data: [{ id: 1, name: 'Test Campaign' }],
        count: 1
      });
  });

  it('should list campaigns with mocked authentication', async () => {
    // Constructor does NOT trigger auth - should not fail
    const client = new CakemailClient({
      email: 'test@example.com',
      password: 'test-password'
    });

    // This is the first API call - triggers auth then campaigns request
    const campaigns = await client.campaigns.list();

    expect(campaigns.data).toHaveLength(1);
    expect(campaigns.data[0].name).toBe('Test Campaign');
  });
});
```

## Possible Issues in CLI Tests

If the CLI tests are failing, it might be due to:

### Issue 1: Wrong OAuth Endpoint
The SDK uses `/token` not `/oauth/token`:

```typescript
// ❌ Wrong
nock('https://api.cakemail.dev')
  .post('/oauth/token')
  .reply(200, {...});

// ✅ Correct
nock('https://api.cakemail.dev')
  .post('/token')
  .reply(200, {...});
```

### Issue 2: Missing Required OAuth Response Fields
OAuth response must include ALL these fields:

```typescript
{
  access_token: 'mock-token',
  refresh_token: 'mock-refresh-token',  // Required!
  token_type: 'Bearer',                 // Required!
  expires_in: 3600,                     // Required!
  scope: 'read write'                   // Required!
}
```

### Issue 3: Content-Type Header
The SDK sends `application/x-www-form-urlencoded`:

```typescript
nock('https://api.cakemail.dev')
  .post('/token')
  .matchHeader('Content-Type', 'application/x-www-form-urlencoded')
  .reply(200, {...});
```

### Issue 4: Request Body Format
The OAuth request body is URL-encoded:

```typescript
nock('https://api.cakemail.dev')
  .post('/token', (body) => {
    // Body will be URLSearchParams object or string like:
    // "grant_type=password&username=test%40example.com&password=test"
    return true;
  })
  .reply(200, {...});
```

### Issue 5: Nock Scope Not Activated
Make sure nock interceptors are set up before creating the client:

```typescript
// ✅ Correct order
beforeEach(() => {
  // Setup mocks FIRST
  nock('https://api.cakemail.dev')...
});

it('test', async () => {
  // Create client AFTER mocks are ready
  const client = new CakemailClient({...});

  // Make API calls
  await client.campaigns.list();
});
```

### Issue 6: Base URL Mismatch
Ensure the mock URL matches the SDK's base URL exactly:

```typescript
// ✅ Both should match
const client = new CakemailClient({
  email: 'test@example.com',
  password: 'test-password',
  baseURL: 'https://api.cakemail.dev'  // Must match nock URL
});

nock('https://api.cakemail.dev')  // Must match client baseURL
  .post('/token')
  .reply(200, {...});
```

## Complete Working Example

```typescript
import { describe, it, expect, beforeEach, afterEach } from 'vitest';
import nock from 'nock';
import { CakemailClient } from '@cakemail-org/cakemail-sdk';

describe('Cakemail SDK with nock', () => {
  const BASE_URL = 'https://api.cakemail.dev';

  beforeEach(() => {
    // Clean all mocks before each test
    nock.cleanAll();
  });

  afterEach(() => {
    // Verify all expected HTTP calls were made
    expect(nock.isDone()).toBe(true);
  });

  it('should authenticate and list campaigns', async () => {
    // Step 1: Mock OAuth authentication
    const authScope = nock(BASE_URL)
      .post('/token')
      .reply(200, {
        access_token: 'mock-access-token-12345',
        refresh_token: 'mock-refresh-token-67890',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write'
      });

    // Step 2: Mock campaigns API
    const campaignsScope = nock(BASE_URL)
      .get('/campaigns')
      .matchHeader('Authorization', 'Bearer mock-access-token-12345')
      .reply(200, {
        data: [
          { id: 1, name: 'Test Campaign 1' },
          { id: 2, name: 'Test Campaign 2' }
        ],
        count: 2
      });

    // Step 3: Create client (no auth happens yet)
    const client = new CakemailClient({
      email: 'test@example.com',
      password: 'test-password',
      baseURL: BASE_URL
    });

    // Step 4: Make API call (triggers auth, then campaigns request)
    const result = await client.campaigns.list();

    // Step 5: Verify results
    expect(result.data).toHaveLength(2);
    expect(result.data[0].name).toBe('Test Campaign 1');
    expect(result.count).toBe(2);

    // Verify both HTTP calls were made
    expect(authScope.isDone()).toBe(true);
    expect(campaignsScope.isDone()).toBe(true);
  });

  it('should reuse cached token for multiple requests', async () => {
    // Auth should only happen once
    const authScope = nock(BASE_URL)
      .post('/token')
      .once()  // Should only be called once
      .reply(200, {
        access_token: 'cached-token',
        refresh_token: 'refresh-token',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write'
      });

    // Mock multiple API calls
    nock(BASE_URL)
      .get('/campaigns')
      .reply(200, { data: [], count: 0 });

    nock(BASE_URL)
      .get('/lists')
      .reply(200, { data: [], count: 0 });

    const client = new CakemailClient({
      email: 'test@example.com',
      password: 'test-password',
      baseURL: BASE_URL
    });

    // Make multiple API calls - should only auth once
    await client.campaigns.list();
    await client.lists.list();

    // Auth was called exactly once
    expect(authScope.isDone()).toBe(true);
  });

  it('should handle authentication errors gracefully', async () => {
    // Mock failed authentication
    nock(BASE_URL)
      .post('/token')
      .reply(401, {
        error: 'invalid_credentials',
        message: 'Invalid email or password'
      });

    const client = new CakemailClient({
      email: 'wrong@example.com',
      password: 'wrong-password',
      baseURL: BASE_URL
    });

    // Should throw authentication error
    await expect(client.campaigns.list()).rejects.toThrow();
  });
});
```

## Debugging Failed Tests

If tests are still failing, add debug logging:

```typescript
import { CakemailClient } from '@cakemail-org/cakemail-sdk';
import nock from 'nock';

// Enable nock debugging
process.env.DEBUG = 'nock.*';

// Log all HTTP requests
nock.recorder.rec({
  output_objects: true,
  enable_reqheaders_recording: true
});

// Run your test
const client = new CakemailClient({
  email: 'test@example.com',
  password: 'test-password'
});

await client.campaigns.list();

// See what requests were actually made
const recordings = nock.recorder.play();
console.log('HTTP Requests Made:', recordings);
```

## Verification Checklist

- [ ] OAuth endpoint is `/token` not `/oauth/token`
- [ ] OAuth response includes all required fields (access_token, refresh_token, token_type, expires_in, scope)
- [ ] Base URL matches between client and nock mocks
- [ ] Nock interceptors are set up BEFORE creating CakemailClient
- [ ] Content-Type header is `application/x-www-form-urlencoded`
- [ ] Token is used in Authorization header: `Bearer <token>`
- [ ] All nock scopes are being satisfied (use `nock.isDone()`)

## Conclusion

**The SDK already supports testing with HTTP mocking.** If CLI tests are failing, it's likely due to:
1. Wrong OAuth endpoint path
2. Missing required OAuth response fields
3. Base URL mismatch
4. Incorrect mock setup order

The bug report's proposed solutions (lazy auth, DI, test mode) are **already implemented** via lazy authentication.
