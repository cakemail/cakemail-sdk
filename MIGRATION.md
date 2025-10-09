# Migration Guide

This guide helps you migrate from the old SDK location to the new independent repository.

## Overview

The Cakemail SDK has been extracted from the `cakemail-n8n-nodes` monorepo into its own independent repository at `https://github.com/cakemail/cakemail-sdk`.

**Old location:** `cakemail-n8n-nodes/packages/cakemail-sdk`
**New location:** `https://github.com/cakemail/cakemail-sdk`

## Why the Change?

The SDK is now an independent package that can be shared across multiple projects:

- **Cakemail CLI** - Command-line interface
- **Cakemail n8n Node** - Workflow automation integration
- **Your custom applications** - Any TypeScript/JavaScript project

This separation provides:
- ✅ Independent versioning and release cycle
- ✅ Better discoverability on npm and GitHub
- ✅ Cleaner dependency management
- ✅ Easier contribution workflow

## For n8n Node Users

**No action required!** The n8n node will continue to work seamlessly. The node already depends on the `cakemail-sdk` package from npm, so the extraction doesn't affect your usage.

If you're updating the n8n node package:

```bash
npm install n8n-nodes-cakemail@latest
```

## For Direct SDK Users

If you were directly using the SDK from the monorepo, update your package.json:

### Before

```json
{
  "dependencies": {
    "cakemail-sdk": "file:../path/to/cakemail-n8n-nodes/packages/cakemail-sdk"
  }
}
```

### After

```json
{
  "dependencies": {
    "cakemail-sdk": "^1.1.0"
  }
}
```

Then reinstall dependencies:

```bash
npm install
```

## For CLI Development

The Cakemail CLI will be refactored to use the SDK instead of duplicating authentication logic. This will happen in a future release.

**Current:** CLI has its own authentication implementation
**Future:** CLI will depend on `cakemail-sdk` package

## API Changes

**None!** The API remains 100% compatible. All imports, types, and methods work exactly the same:

```typescript
// This still works exactly the same
import { CakemailClient } from 'cakemail-sdk';

const client = new CakemailClient({
  email: 'your-email@example.com',
  password: 'your-password',
});

const contacts = await client.contacts.list();
```

## Version Compatibility

| SDK Version | n8n Node Version | CLI Version |
|-------------|------------------|-------------|
| 1.1.0       | 1.3.0+           | 0.8.0+      |
| 1.0.4       | 1.2.1            | 0.7.0+      |
| 1.0.0       | 1.0.0+           | N/A         |

## New Repository URLs

- **GitHub:** https://github.com/cakemail/cakemail-sdk
- **npm:** https://www.npmjs.com/package/cakemail-sdk
- **Issues:** https://github.com/cakemail/cakemail-sdk/issues

## Contributing

Contributions are now easier! Instead of navigating a monorepo, you can:

1. Clone the SDK repository directly
2. Make your changes
3. Run tests: `npm test`
4. Submit a pull request

See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## Questions?

If you have any questions about the migration:

- Open an issue: https://github.com/cakemail/cakemail-sdk/issues
- Check the documentation: https://docs.cakemail.com
- Review the README: [README.md](README.md)
