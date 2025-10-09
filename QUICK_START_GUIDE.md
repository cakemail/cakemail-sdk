# Quick Start Guide - Deploy SDK to GitHub

This guide provides the fastest path to deploying the extracted SDK to GitHub and npm.

## Prerequisites

- GitHub CLI installed (`gh`)
- npm account with publish permissions
- GitHub organization access (`cakemail`)

## 5-Minute Deployment

### Step 1: Create GitHub Repository (1 min)

```bash
cd /Users/francoislane/dev/cakemail-sdk

# Create repository on GitHub
gh repo create cakemail/cakemail-sdk \
  --public \
  --description "TypeScript SDK for Cakemail API" \
  --homepage "https://www.npmjs.com/package/cakemail-sdk"
```

### Step 2: Push Code to GitHub (1 min)

```bash
# Add remote
git remote add origin git@github.com:cakemail/cakemail-sdk.git

# Push all commits
git push -u origin main
```

### Step 3: Configure npm Token (1 min)

```bash
# Generate npm token (if needed)
npm login
# Visit: https://www.npmjs.com/settings/YOUR_USERNAME/tokens

# Add token to GitHub secrets
gh secret set NPM_TOKEN -b "YOUR_NPM_TOKEN"
```

### Step 4: Create Release (1 min)

```bash
# Tag and create GitHub release
gh release create v1.1.0 \
  --title "v1.1.0 - Initial Independent Release" \
  --notes-file - <<'EOF'
This is the first release of the Cakemail SDK as an independent repository.

**Features:**
- 72 API operations across 13 resources
- OAuth 2.0 authentication with automatic token refresh
- Comprehensive TypeScript type definitions
- Retry logic with exponential backoff
- Multi-tenant support
- 72 passing unit tests

**Resources:**
- Accounts (4 operations)
- Contacts (8 operations)
- Lists (6 operations)
- Campaigns (17 operations)
- Webhooks (6 operations)
- Segments (6 operations)
- Reports (11 operations)
- Email API v2 (3 operations)
- Custom Attributes (4 operations)

See [CHANGELOG.md](https://github.com/cakemail/cakemail-sdk/blob/main/CHANGELOG.md) for full details.
EOF
```

**This will automatically trigger the publish workflow and publish to npm!**

### Step 5: Verify Deployment (1 min)

```bash
# Check GitHub Actions
gh run list --limit 5

# Check npm package (wait 2-3 minutes after release)
npm view cakemail-sdk

# Test installation
npm install cakemail-sdk@latest
```

## Optional: Configure Branch Protection

```bash
# Protect main branch
gh api repos/cakemail/cakemail-sdk/branches/main/protection \
  --method PUT \
  --field required_status_checks[strict]=true \
  --field required_status_checks[contexts][]=test \
  --field enforce_admins=false \
  --field required_pull_request_reviews[required_approving_review_count]=1 \
  --field restrictions=null
```

## Verify Everything Works

```bash
# 1. Check GitHub repository
gh repo view cakemail/cakemail-sdk --web

# 2. Check CI status
gh run watch

# 3. Check npm package
npm info cakemail-sdk

# 4. Test in a new project
mkdir /tmp/test-sdk
cd /tmp/test-sdk
npm init -y
npm install cakemail-sdk
node -e "console.log(require('cakemail-sdk'))"
```

## Troubleshooting

### Issue: NPM_TOKEN not working

**Solution:** Verify token has "Automation" type and "Publish" permission

```bash
# Regenerate token at: https://www.npmjs.com/settings/YOUR_USERNAME/tokens
# Then update GitHub secret:
gh secret set NPM_TOKEN -b "NEW_TOKEN"
```

### Issue: GitHub Actions failing

**Solution:** Check workflow logs

```bash
gh run view --log-failed
```

### Issue: npm package not visible

**Solution:** Wait 2-3 minutes after publish completes, then:

```bash
npm cache clean --force
npm view cakemail-sdk@latest
```

## What Happens After Deployment

1. **GitHub Actions CI** runs on every push and PR
2. **Automated Publishing** happens on every GitHub release
3. **npm Package** is available at: https://www.npmjs.com/package/cakemail-sdk
4. **GitHub Repository** is available at: https://github.com/cakemail/cakemail-sdk

## Next: Update Dependent Projects

### Update n8n Node Repository

```bash
cd /Users/francoislane/dev/cakemail-n8n-nodes

# Remove SDK from workspaces
# Edit package.json: Remove "packages/cakemail-sdk" from workspaces array

# Commit changes
git add package.json
git commit -m "Remove SDK package (moved to independent repository)"
git push
```

### Update Cakemail CLI

```bash
cd "/Users/francoislane/Claude/Cakemail CLI"

# Add SDK dependency
npm install cakemail-sdk@^1.1.0

# Refactor client.ts to use SDK
# (See NEXT_STEPS.md for detailed instructions)
```

## Support

If you encounter any issues:
- Check GitHub Actions logs: `gh run list`
- View workflow details: `gh run view`
- Check npm publish status: `npm view cakemail-sdk`
- Review detailed instructions in **NEXT_STEPS.md**

## Success Criteria

✅ GitHub repository created and accessible
✅ All commits pushed to `main` branch
✅ GitHub Actions CI passing
✅ npm package published and installable
✅ Documentation visible on GitHub
✅ Repository configured with proper settings

Once these are complete, the SDK extraction is fully deployed! 🎉
