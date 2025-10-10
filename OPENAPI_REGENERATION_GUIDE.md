# OpenAPI Regeneration Guide

This guide explains how to regenerate the SDK when the Cakemail OpenAPI specification is updated.

## Overview

The Cakemail SDK uses **automated code generation** from the OpenAPI specification to maintain 100% API coverage with minimal manual effort. When the OpenAPI spec is updated (new endpoints, changed parameters, new models, etc.), you need to regenerate the SDK code.

## Prerequisites

- Node.js >= 18.0.0
- npm or yarn package manager
- Access to the updated `openapi.json` file
- Write access to the repository

## Quick Start

```bash
# 1. Replace the OpenAPI specification
cp /path/to/new/openapi.json ./openapi.json

# 2. Regenerate the SDK
npm run generate

# 3. Run tests to verify
npm test

# 4. Build the SDK
npm run build

# 5. Fix any linting issues
npm run lint
```

## Detailed Step-by-Step Process

### Step 1: Obtain the Updated OpenAPI Specification

You have two options:

**Option A: Download from Cakemail API**
```bash
curl https://api.cakemail.dev/openapi.json > openapi.json
```

**Option B: Receive from Cakemail Team**
```bash
# Place the provided openapi.json file in the repository root
cp /path/to/provided/openapi.json ./openapi.json
```

### Step 2: Backup Current Generated Code (Optional but Recommended)

```bash
# Create a backup of the current generated code
cp -r src/generated src/generated.backup

# Or commit current state to git
git add -A
git commit -m "chore: backup before OpenAPI regeneration"
```

### Step 3: Regenerate the SDK

```bash
npm run generate
```

This command runs `openapi-typescript-codegen` with the following configuration:
- **Input**: `./openapi.json`
- **Output**: `./src/generated`
- **HTTP Client**: Axios
- **Options**: useOptions, useUnionTypes enabled

**What gets regenerated:**
- `src/generated/models/*` - All TypeScript interfaces and types
- `src/generated/services/*` - All API service classes
- `src/generated/core/*` - Core utilities (request handler, OpenAPI config)
- `src/generated/index.ts` - Main export file

**What does NOT get regenerated (your custom code):**
- `src/client.ts` - Main CakemailClient wrapper
- `src/auth/*` - TokenManager and authentication logic
- `src/resources/*` - Resource-specific wrappers
- `src/http/*` - HTTP client with retry logic
- `src/errors/*` - Custom error classes
- `src/types/*` - Custom type definitions
- `src/__tests__/*` - All test files

### Step 4: Review Generated Changes

```bash
# See what changed
git diff src/generated

# Check for new services
ls -la src/generated/services/

# Check for new models
ls -la src/generated/models/
```

**Important things to look for:**
- **New services**: May need to be exposed in `src/client.ts`
- **Breaking changes**: Parameter renames, type changes, removed endpoints
- **New models**: May need custom type wrappers in `src/types/`

### Step 5: Update Integration Code (If Needed)

If the OpenAPI changes include breaking changes or new services:

#### A. Expose New Services in Client

If new services were added, update `src/client.ts`:

```typescript
// Import the new service
import { NewFeatureService } from './generated';

// In the CakemailClient class, add the service
export class CakemailClient {
  // ... existing code ...

  /** New feature management */
  public readonly newFeature = NewFeatureService;
}
```

#### B. Update Resource Wrappers

If you have custom wrappers in `src/resources/`, update them if needed:

```typescript
// Example: src/resources/campaigns.ts
// Update method signatures if parameters changed
async create(data: CreateCampaignRequest): Promise<Campaign> {
  // Update implementation if needed
}
```

#### C. Update Custom Types

If new features require custom type definitions:

```typescript
// src/types/newfeature.ts
export interface NewFeature {
  // Define custom types as needed
}
```

### Step 6: Update Tests

Run existing tests to see what broke:

```bash
npm test
```

Fix any broken tests:

```typescript
// Update test expectations if API contracts changed
it('should create campaign with new required field', async () => {
  const campaign = await client.campaigns.create({
    name: 'Test',
    subject: 'Subject',
    newRequiredField: 'value' // New required parameter
  });
  expect(campaign).toBeDefined();
});
```

Add tests for new features:

```bash
# Create new test file
touch src/__tests__/newfeature.test.ts
```

### Step 7: Fix Linting Issues

```bash
npm run lint
```

Common issues after regeneration:
- Unused imports in generated code (can be ignored if in `src/generated/`)
- Type inconsistencies (fix in integration code)

### Step 8: Build and Verify

```bash
# Clean previous build
npm run clean

# Build fresh
npm run build

# Verify build output
ls -la dist/
```

### Step 9: Update Documentation

Update README.md and other docs if:
- New major features were added
- Breaking changes require migration notes
- New examples are needed

```bash
# Update the README with new examples
vim README.md

# Update CHANGELOG
vim CHANGELOG.md
```

### Step 10: Version and Publish

Based on the changes, determine the version bump:

**Patch (2.0.x)**: Bug fixes, no API changes
```bash
npm version patch
```

**Minor (2.x.0)**: New features, backward compatible
```bash
npm version minor
```

**Major (x.0.0)**: Breaking changes
```bash
npm version major
```

Then commit and publish:

```bash
# Commit all changes
git add -A
git commit -m "feat: regenerate SDK from OpenAPI v1.19.0

- Add new XYZ service
- Update Campaign model with new fields
- Breaking change: Rename contactId to contact_id in Contact model

BREAKING CHANGE: Contact model field names changed to snake_case"

# Push to remote
git push

# Publish (if tests pass)
npm publish --access public
```

## Troubleshooting

### Issue: Generation Fails with "Cannot find module"

**Solution:**
```bash
# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install
```

### Issue: TypeScript Compilation Errors After Regeneration

**Solution:**
```bash
# Check what changed
git diff src/generated

# Common fixes:
# 1. Update imports in integration code
# 2. Fix type mismatches
# 3. Update method signatures in resources/
```

### Issue: Tests Fail After Regeneration

**Solution:**
```bash
# Run tests in verbose mode
npm test -- --verbose

# Fix issues one by one:
# 1. Update mock data to match new schemas
# 2. Add new required fields
# 3. Update assertions
```

### Issue: Generated Code Has Linting Errors

**Solution:**
```bash
# Most linting errors in generated code can be ignored
# For critical errors, add eslint-disable comments:

# Or update .eslintrc.js to ignore generated folder:
{
  "ignorePatterns": ["src/generated/**/*"]
}
```

### Issue: Breaking Changes in OpenAPI Spec

**Solution:**
1. Document all breaking changes in CHANGELOG.md
2. Create migration guide in docs/
3. Bump major version
4. Deprecate old package version with warnings

Example migration guide:

```markdown
## Migration from v2.x to v3.x

### Breaking Change: Contact Field Names

**Before (v2.x):**
```typescript
const contact = await client.contacts.create({
  firstName: 'John',
  lastName: 'Doe'
});
```

**After (v3.x):**
```typescript
const contact = await client.contacts.create({
  first_name: 'John',
  last_name: 'Doe'
});
```
```

## Automated Regeneration (CI/CD)

For automated regeneration when OpenAPI spec changes:

### GitHub Actions Workflow

Create `.github/workflows/regenerate-sdk.yml`:

```yaml
name: Regenerate SDK

on:
  workflow_dispatch:
    inputs:
      openapi_url:
        description: 'OpenAPI spec URL'
        required: true
        default: 'https://api.cakemail.dev/openapi.json'

jobs:
  regenerate:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20.x'

      - name: Install dependencies
        run: npm ci

      - name: Download OpenAPI spec
        run: curl ${{ github.event.inputs.openapi_url }} > openapi.json

      - name: Regenerate SDK
        run: npm run generate

      - name: Run tests
        run: npm test

      - name: Build
        run: npm run build

      - name: Create Pull Request
        uses: peter-evans/create-pull-request@v5
        with:
          commit-message: 'chore: regenerate SDK from updated OpenAPI spec'
          title: 'Regenerate SDK from OpenAPI'
          body: |
            Automated SDK regeneration from OpenAPI specification.

            Please review:
            - [ ] New services added
            - [ ] Breaking changes documented
            - [ ] Tests updated
            - [ ] Version bumped appropriately
          branch: sdk-regeneration
```

## Best Practices

### 1. Always Test After Regeneration
```bash
npm test && npm run build && npm run lint
```

### 2. Review Generated Code Changes
```bash
git diff src/generated | less
```

### 3. Update Version Appropriately
- Patch: Bug fixes only
- Minor: New features, backward compatible
- Major: Breaking changes

### 4. Document Changes
Always update CHANGELOG.md with:
- What changed in the API
- What changed in the SDK
- Migration notes for breaking changes

### 5. Communicate Breaking Changes
- Update README with migration guide
- Email SDK users about breaking changes
- Provide deprecation warnings one version before removal

## Checklist

Use this checklist for each regeneration:

- [ ] Back up current code (git commit or backup folder)
- [ ] Download/receive updated openapi.json
- [ ] Run `npm run generate`
- [ ] Review git diff of generated code
- [ ] Update `src/client.ts` with new services (if any)
- [ ] Update resource wrappers (if needed)
- [ ] Run `npm test` and fix failing tests
- [ ] Run `npm run build` and verify success
- [ ] Run `npm run lint` and fix critical errors
- [ ] Update README.md (if new features added)
- [ ] Update CHANGELOG.md
- [ ] Bump version (patch/minor/major)
- [ ] Commit with descriptive message
- [ ] Create PR or push directly (based on team workflow)
- [ ] Publish to npm (after approval)
- [ ] Tag release in GitHub
- [ ] Announce changes to SDK users (if breaking)

## Support

If you encounter issues during regeneration:

1. Check this guide's Troubleshooting section
2. Review previous regeneration commits: `git log --grep="regenerate"`
3. Open an issue on GitHub with:
   - OpenAPI version being used
   - Error messages
   - Steps to reproduce
4. Contact the SDK maintainers

## Additional Resources

- [OpenAPI TypeScript Codegen Documentation](https://github.com/ferdikoomen/openapi-typescript-codegen)
- [Cakemail API Documentation](https://docs.cakemail.com)
- [SDK Repository](https://github.com/cakemail/cakemail-sdk)
- [Semantic Versioning Guide](https://semver.org/)
