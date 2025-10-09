/**
 * Cakemail SDK for Node.js
 *
 * @packageDocumentation
 */

// Main client
export { CakemailClient, CakemailClientConfig } from './client';

// Error classes
export {
  CakemailError,
  CakemailAPIError,
  CakemailAuthError,
  CakemailMFARequiredError,
  CakemailNetworkError,
  CakemailValidationError,
} from './errors';

// Type definitions
export * from './types';

// Resource clients (for advanced usage)
export {
  AccountsClient,
  ContactsClient,
  ListsClient,
  CampaignsClient,
  SegmentsClient,
  ReportsClient,
  EmailClient,
  CustomAttributesClient,
} from './resources';
