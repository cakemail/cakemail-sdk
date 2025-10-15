# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.1.0] - 2025-10-15

### Added
- **Access Token Authentication** - Support for direct access token authentication as an alternative to email/password
  - Pass pre-existing access tokens from external OAuth flows
  - Optional refresh token support for automatic token renewal
  - Configurable token expiration and scope
  - Ideal for web applications, service accounts, and token-based auth systems

### Example Usage
```typescript
// Access token authentication
const client = new CakemailClient({
  accessToken: 'your-access-token',
  refreshToken: 'your-refresh-token', // Optional
  expiresIn: 3600, // Optional
  scope: 'read write' // Optional
});
```

### Use Cases
- Web applications with browser-based OAuth flows
- Service accounts with pre-generated tokens
- Integration with external authentication systems
- Token-based authentication without storing passwords

## [2.0.1] - 2025-10-14

### Fixed
- **OAuth Encoding Bug** - Fixed authentication failure for emails containing `+` character
  - URLs with special characters like `f+n8n@example.com` now authenticate correctly
  - Changed URLSearchParams handling to preserve proper encoding

## [2.0.0] - 2025-10-09

### 🎉 Major Release: 100% API Coverage

This major release achieves **100% coverage of the Cakemail API** through OpenAPI code generation, expanding from 72 operations (31%) to **232 operations (100%)** across 30 service classes.

### Added

#### 30 Generated Service Classes
All services use the existing TokenManager for OAuth 2.0 authentication:

**New Resources (Previously Unavailable):**
- **SenderService** (7 operations) - Sender management and email verification
- **TemplateService** (6 operations) - Email template management
- **SubAccountService** (10 operations) - Multi-tenant sub-account operations
- **UserService** (15 operations) - Team member and user management
- **DomainService** (3 operations) - Domain configuration
- **DkimService** (4 operations) - DKIM key management
- **WorkflowService** (15 operations) - Marketing automation workflows
- **ActionService** (8 operations) - Workflow action configuration
- **TransactionalEmailService** (10 operations) - Transactional email templates
- **FormService** (5 operations) - Lead capture forms
- **LogService** (12 operations) - Activity logs and audit trails
- **TaskService** (3 operations) - Async task monitoring
- **CampaignBlueprintService** (3 operations) - Campaign templates
- **WorkflowBlueprintService** (4 operations) - Workflow templates
- **SystemEmailService** (3 operations) - System email configuration
- **LogoService** (2 operations) - Brand logo management
- **LinksService** (1 operation) - Link tracking
- **TokenService** (3 operations) - Token management

**Enhanced Coverage (Generated Versions):**
- **AccountService** - Complete account management
- **CampaignService** - Full campaign operations
- **ContactService** - Comprehensive contact management
- **ListService** - Complete list operations
- **SegmentService** - Segmentation with all filters
- **ReportService** - Analytics and reporting
- **WebhookService** - Webhook configuration
- **CustomAttributeService** - Custom field management
- **InterestService** - Contact interests
- **TagsService** - Contact tagging
- **SuppressedEmailService** - Suppression list management
- **EmailApiService** - Email API v2

### Changed

#### Breaking Changes
- **Minimum Node.js version**: Now requires Node.js 18+ (was 16+)
- **Service Access Pattern**: New generated services use static methods:
  ```typescript
  // Old (still supported but deprecated)
  await client.campaigns.list();

  // New (recommended)
  await client.campaignService.listCampaigns({ accountId: 123 });
  ```

#### Deprecations
Legacy resource clients are deprecated but remain functional for backward compatibility:
- `client.accounts` → Use `client.accountService`
- `client.contacts` → Use `client.contactService`
- `client.lists` → Use `client.listService`
- `client.campaigns` → Use `client.campaignService`
- `client.segments` → Use `client.segmentService`
- `client.reports` → Use `client.reportService`
- `client.webhooks` → Use `client.webhookService`
- `client.email` → Use `client.emailApiService`
- `client.customAttributes` → Use `client.customAttributeService`

### Technical Improvements
- **Type Safety**: 494 TypeScript models for complete type coverage
- **Code Generation**: Automated SDK generation from OpenAPI spec
- **Authentication**: Integrated TokenManager with generated services
- **Maintainability**: Regenerate SDK when API changes
- **Documentation**: JSDoc comments on all operations

### Migration Guide

#### Using New Services
```typescript
import { CakemailClient } from 'cakemail-sdk';

const client = new CakemailClient({
  email: 'user@example.com',
  password: 'password'
});

// List senders (new in v2.0.0)
const senders = await client.senderService.listSenders({
  accountId: 123,
  page: 1,
  perPage: 50
});

// List templates (new in v2.0.0)
const templates = await client.templateService.listTemplates({
  accountId: 123
});

// Create workflow (new in v2.0.0)
const workflow = await client.workflowService.createWorkflow({
  accountId: 123,
  requestBody: { name: 'Welcome Series' }
});
```

#### Backward Compatibility
```typescript
// Legacy clients still work (deprecated)
const campaigns = await client.campaigns.list();  // ✓ Still works
const contacts = await client.contacts.list();    // ✓ Still works
```

### Statistics
- **Operations**: 232 (100% coverage, up from 72)
- **Services**: 30 service classes
- **Models**: 494 TypeScript definitions
- **Lines of Code**: ~50,000+ generated
- **Coverage Increase**: +69 percentage points

## [1.1.0] - 2024-10-08

### Added
- Reports resource with 11 operations for analytics and reporting
  - Campaign statistics (opens, clicks, bounces, etc.)
  - Campaign link statistics with pagination
  - List statistics
  - Account statistics (self and child accounts)
  - Campaign report exports (CSV/Excel)
  - Export management (list, create, get, download, delete)
- Email API v2 resource with 3 operations for transactional email
  - Submit email with tracking and tags
  - Retrieve email by ID
  - Render email content
- Custom Attributes resource with 4 operations
  - List custom attributes for a list
  - Get custom attribute by name
  - Create custom attribute (text, number, date, datetime, boolean)
  - Delete custom attribute
- Segments resource with 6 operations
  - List segments with filtering
  - Get segment by ID
  - Create segment with dynamic filters
  - Update segment
  - Delete segment
  - Get segment contacts

### Changed
- Improved error messages for authentication failures
- Enhanced TypeScript type definitions

## [1.0.4] - 2024-10-07

### Fixed
- Webhook signature verification for Railway.com hosting environments
- Token refresh retry logic

## [1.0.0] - 2024-10-06

### Added
- Initial release
- Accounts resource (4 operations)
- Contacts resource (8 operations)
- Lists resource (6 operations)
- Campaigns resource (17 operations)
- Webhooks resource (6 operations)
- OAuth 2.0 authentication with automatic token refresh
- Retry logic with exponential backoff
- Multi-tenant support
- Comprehensive error handling
- TypeScript type definitions
- Unit tests

[1.1.0]: https://github.com/cakemail/cakemail-sdk/compare/v1.0.4...v1.1.0
[1.0.4]: https://github.com/cakemail/cakemail-sdk/compare/v1.0.0...v1.0.4
[1.0.0]: https://github.com/cakemail/cakemail-sdk/releases/tag/v1.0.0
