import { CakemailClient } from '../client';
import axios from 'axios';
import MockAdapter from 'axios-mock-adapter';

describe('SDK Testability', () => {
  let mock: MockAdapter;

  beforeEach(() => {
    // Create axios mock
    mock = new MockAdapter(axios);
  });

  afterEach(() => {
    mock.restore();
  });

  it('should NOT authenticate in constructor', () => {
    // This should NOT trigger any HTTP requests
    const client = new CakemailClient({
      email: 'test@example.com',
      password: 'test-password',
      baseURL: 'https://api.cakemail.dev',
    });

    // Verify no HTTP requests were made
    expect(mock.history.post.length).toBe(0);
    expect(mock.history.get.length).toBe(0);

    // Client should exist
    expect(client).toBeDefined();
  });

  it('should authenticate lazily on first API call', async () => {
    // Mock OAuth token endpoint
    mock.onPost('https://api.cakemail.dev/token').reply(200, {
      access_token: 'mock-access-token',
      refresh_token: 'mock-refresh-token',
      token_type: 'Bearer',
      expires_in: 3600,
      scope: 'read write',
    });

    // Mock campaigns endpoint
    mock
      .onGet('https://api.cakemail.dev/campaigns')
      .reply(200, {
        data: [{ id: 1, name: 'Test Campaign' }],
        count: 1,
      });

    // Create client - no auth yet
    const client = new CakemailClient({
      email: 'test@example.com',
      password: 'test-password',
      baseURL: 'https://api.cakemail.dev',
    });

    // Still no HTTP requests
    expect(mock.history.post.length).toBe(0);

    // Make first API call - triggers auth
    const campaigns = await client.campaigns.list();

    // Now we should have made requests
    expect(mock.history.post.length).toBe(1); // OAuth
    expect(mock.history.get.length).toBe(1); // Campaigns

    // Verify OAuth request (axios-mock-adapter records relative URLs)
    expect(mock.history.post[0].url).toBe('/token');

    // Verify campaigns request
    expect(mock.history.get[0].url).toBe('/campaigns');
    expect(campaigns.data).toHaveLength(1);
    expect(campaigns.data[0].name).toBe('Test Campaign');
  });

  it('should reuse cached token for multiple requests', async () => {
    // Mock OAuth - should only be called once
    mock.onPost('https://api.cakemail.dev/token').replyOnce(200, {
      access_token: 'cached-token',
      refresh_token: 'refresh-token',
      token_type: 'Bearer',
      expires_in: 3600,
      scope: 'read write',
    });

    // Mock multiple endpoints
    mock.onGet('https://api.cakemail.dev/campaigns').reply(200, { data: [], count: 0 });
    mock.onGet('https://api.cakemail.dev/lists').reply(200, { data: [], count: 0 });

    const client = new CakemailClient({
      email: 'test@example.com',
      password: 'test-password',
      baseURL: 'https://api.cakemail.dev',
    });

    // Make multiple API calls
    await client.campaigns.list();
    await client.lists.list();

    // Auth should only happen once
    expect(mock.history.post.length).toBe(1);

    // But we made 2 GET requests
    expect(mock.history.get.length).toBe(2);
  });

  it('should be testable with fully mocked HTTP client', async () => {
    // Mock OAuth
    mock.onPost('https://api.cakemail.dev/token').reply(200, {
      access_token: 'test-token',
      refresh_token: 'test-refresh',
      token_type: 'Bearer',
      expires_in: 3600,
      scope: 'read write',
    });

    // Mock specific campaign endpoint
    mock
      .onGet('https://api.cakemail.dev/campaigns', {
        params: { status: 'sent' },
      })
      .reply(200, {
        data: [
          { id: 1, name: 'Campaign 1', status: 'sent' },
          { id: 2, name: 'Campaign 2', status: 'sent' },
        ],
        count: 2,
      });

    const client = new CakemailClient({
      email: 'test@example.com',
      password: 'test-password',
      baseURL: 'https://api.cakemail.dev',
    });

    // Test specific query parameters (cast to any to avoid enum validation in test)
    const sentCampaigns = await client.campaigns.list({ status: 'sent' as any });

    expect(sentCampaigns.data).toHaveLength(2);
    expect(sentCampaigns.data.every((c: any) => c.status === 'sent')).toBe(true);
  });

  it('should handle authentication errors in tests', async () => {
    // Mock failed authentication
    mock.onPost('https://api.cakemail.dev/token').reply(401, {
      error: 'invalid_credentials',
      message: 'Invalid email or password',
    });

    const client = new CakemailClient({
      email: 'wrong@example.com',
      password: 'wrong-password',
      baseURL: 'https://api.cakemail.dev',
    });

    // Should throw authentication error on first API call
    await expect(client.campaigns.list()).rejects.toThrow();

    // Verify auth was attempted
    expect(mock.history.post.length).toBe(1);
    expect(mock.history.post[0].url).toBe('/token');
  });
});
