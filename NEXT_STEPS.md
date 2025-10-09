# Next Steps for SDK Repository Setup

This document outlines the remaining steps to fully establish the independent Cakemail SDK repository.

## ✅ Completed

- [x] Created new repository structure at `/Users/francoislane/dev/cakemail-sdk`
- [x] Initialized git repository
- [x] Copied SDK source code from monorepo
- [x] Set up package.json with correct dependencies
- [x] Configured TypeScript (tsconfig.json)
- [x] Configured Jest for testing (jest.config.js)
- [x] Configured ESLint (.eslintrc.js)
- [x] Created .gitignore and .npmignore
- [x] Set up GitHub Actions CI/CD workflows
- [x] Created LICENSE (MIT)
- [x] Updated README with correct package names and URLs
- [x] Created CONTRIBUTING.md
- [x] Created CHANGELOG.md
- [x] Created MIGRATION.md guide
- [x] Verified build works (72 passing tests)
- [x] Created initial git commits

## 🚀 Next Steps

### 1. Create GitHub Repository

**Action:** Create a new repository on GitHub

```bash
# Option A: Using GitHub CLI (if installed)
gh repo create cakemail/cakemail-sdk --public --description "TypeScript SDK for Cakemail API" --homepage "https://www.npmjs.com/package/cakemail-sdk"

# Option B: Manually via GitHub web interface
# 1. Go to https://github.com/organizations/cakemail/repositories/new
# 2. Repository name: cakemail-sdk
# 3. Description: TypeScript SDK for Cakemail API
# 4. Public repository
# 5. Do NOT initialize with README (we already have one)
# 6. Create repository
```

### 2. Push Local Repository to GitHub

```bash
cd /Users/francoislane/dev/cakemail-sdk
git remote add origin git@github.com:cakemail/cakemail-sdk.git
git branch -M main
git push -u origin main
```

### 3. Configure GitHub Repository Settings

**Repository Settings > General:**
- ✅ Enable "Allow squash merging"
- ✅ Enable "Allow auto-merge"
- ✅ Enable "Automatically delete head branches"

**Repository Settings > Branches:**
- Add branch protection rule for `main`:
  - ✅ Require pull request reviews before merging
  - ✅ Require status checks to pass (CI workflow)
  - ✅ Require branches to be up to date before merging

**Repository Settings > Pages:**
- Enable GitHub Pages (optional, for documentation)

### 4. Add npm Publishing Token

**Action:** Add NPM_TOKEN secret for automated publishing

1. Generate npm token: https://www.npmjs.com/settings/YOUR_ORG/tokens
2. Go to GitHub repository settings > Secrets and variables > Actions
3. Add new repository secret:
   - Name: `NPM_TOKEN`
   - Value: Your npm token

### 5. Create Initial GitHub Release

```bash
# Using GitHub CLI
gh release create v1.1.0 \
  --title "v1.1.0 - Initial Independent Release" \
  --notes "This is the first release of the Cakemail SDK as an independent repository.

**Features:**
- 72 API operations across 13 resources
- OAuth 2.0 authentication with automatic token refresh
- Comprehensive TypeScript type definitions
- Retry logic with exponential backoff
- Multi-tenant support
- 72 passing unit tests

See [CHANGELOG.md](https://github.com/cakemail/cakemail-sdk/blob/main/CHANGELOG.md) for full details."
```

This will trigger the GitHub Actions workflow to automatically publish to npm.

### 6. Update n8n Node Repository

**Action:** Update the n8n node to remove the embedded SDK package

**File:** `cakemail-n8n-nodes/package.json`

Remove the SDK workspace reference:

```json
{
  "workspaces": [
    "packages/n8n-nodes-cakemail"
    // Remove: "packages/cakemail-sdk"
  ]
}
```

**File:** `cakemail-n8n-nodes/README.md`

Update to reflect that SDK is now independent:

```markdown
This repository contains the n8n node for Cakemail integration.

The Cakemail SDK has been moved to its own repository:
https://github.com/cakemail/cakemail-sdk
```

**Commit and push:**

```bash
cd /Users/francoislane/dev/cakemail-n8n-nodes
git add package.json README.md
git commit -m "Remove SDK package (moved to independent repository)

The Cakemail SDK has been extracted to its own repository at:
https://github.com/cakemail/cakemail-sdk

The n8n node continues to depend on the SDK via npm (cakemail-sdk package)."
git push
```

### 7. Optionally Archive Old SDK Directory

```bash
cd /Users/francoislane/dev/cakemail-n8n-nodes
# Keep for reference but mark as deprecated
echo "# DEPRECATED

This package has been moved to its own repository:
https://github.com/cakemail/cakemail-sdk

Please use the standalone package instead." > packages/cakemail-sdk/DEPRECATED.md
```

### 8. Update Cakemail CLI to Use SDK

**Goal:** Refactor CLI to use SDK instead of duplicating authentication

**Current:** `/Users/francoislane/Claude/Cakemail CLI/src/client.ts` has duplicate OAuth logic

**Refactoring approach:**

1. Add SDK dependency to CLI:
   ```bash
   cd "/Users/francoislane/Claude/Cakemail CLI"
   npm install cakemail-sdk@^1.1.0
   ```

2. Replace `client.ts` with SDK usage:
   ```typescript
   // Before: Custom CakemailClient class
   // After: Use SDK's CakemailClient
   import { CakemailClient } from 'cakemail-sdk';

   export { CakemailClient };
   ```

3. Update CLI commands to use SDK client directly

4. Remove duplicate authentication code

5. Test all CLI commands

6. Update CLI package version (0.8.0 → 0.9.0)

7. Publish updated CLI to npm

### 9. Add Repository Topics on GitHub

Go to repository settings and add topics:
- `typescript`
- `sdk`
- `cakemail`
- `email-marketing`
- `api-client`
- `email`
- `campaigns`
- `transactional-email`

### 10. Add Codecov Integration (Optional)

1. Sign up at https://codecov.io
2. Connect GitHub repository
3. Get upload token
4. Add `CODECOV_TOKEN` secret to GitHub repository

This will enable code coverage reporting in pull requests.

## 📝 Additional Considerations

### Documentation

- Consider creating API documentation with TypeDoc
- Add usage examples in a `/examples` directory
- Create a Wiki on GitHub for advanced topics

### Community

- Add CODE_OF_CONDUCT.md
- Add SECURITY.md with vulnerability reporting instructions
- Add issue templates (.github/ISSUE_TEMPLATE/)
- Add pull request template (.github/PULL_REQUEST_TEMPLATE.md)

### Package Registry

- Consider publishing to GitHub Package Registry in addition to npm
- Add package.json badges to README (version, downloads, license)

### Testing

- Add integration tests (in addition to unit tests)
- Set up end-to-end testing against staging API
- Add continuous integration for multiple Node.js versions

## 🎯 Priority Order

**High Priority (Do First):**
1. Create GitHub repository
2. Push code to GitHub
3. Configure npm publishing secret
4. Create v1.1.0 release
5. Update n8n node repository

**Medium Priority (Do Soon):**
6. Add repository topics
7. Configure branch protection
8. Update CLI to use SDK

**Low Priority (Nice to Have):**
9. Add Codecov integration
10. Create advanced documentation
11. Add community templates

## 📞 Support

If you encounter any issues during setup:
- Check GitHub Actions logs for CI/CD issues
- Verify npm token permissions
- Ensure branch protection rules don't block automated workflows
