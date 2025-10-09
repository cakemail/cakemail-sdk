# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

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
