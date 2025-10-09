import { TokenManager } from './auth/token-manager';
import { HttpClient } from './http/client';
import {
  AccountsClient,
  ContactsClient,
  ListsClient,
  CampaignsClient,
  WebhooksClient,
  SegmentsClient,
  ReportsClient,
  EmailClient,
  CustomAttributesClient,
} from './resources';

/**
 * Cakemail SDK client configuration
 */
export interface CakemailClientConfig {
  /**
   * Cakemail account email
   */
  email: string;

  /**
   * Cakemail account password
   */
  password: string;

  /**
   * API base URL (defaults to https://api.cakemail.dev)
   */
  baseURL?: string;

  /**
   * Request timeout in milliseconds (defaults to 30000)
   */
  timeout?: number;

  /**
   * Maximum number of retry attempts (defaults to 3)
   */
  maxRetries?: number;
}

/**
 * Main Cakemail SDK client
 *
 * @example
 * ```typescript
 * const client = new CakemailClient({
 *   email: 'your-email@example.com',
 *   password: 'your-password'
 * });
 *
 * // Get current account
 * const account = await client.accounts.getSelf();
 *
 * // List contacts
 * const contacts = await client.contacts.list();
 *
 * // Multi-tenant: Access child account data
 * const childContacts = await client.contacts.list(
 *   { status: 'active' },
 *   { accountId: 123 }
 * );
 * ```
 */
export class CakemailClient {
  private tokenManager: TokenManager;
  private httpClient: HttpClient;

  /**
   * Accounts resource
   */
  public readonly accounts: AccountsClient;

  /**
   * Contacts resource
   */
  public readonly contacts: ContactsClient;

  /**
   * Lists resource
   */
  public readonly lists: ListsClient;

  /**
   * Campaigns resource
   */
  public readonly campaigns: CampaignsClient;

  /**
   * Webhooks resource
   */
  public readonly webhooks: WebhooksClient;

  /**
   * Segments resource
   */
  public readonly segments: SegmentsClient;

  /**
   * Reports resource
   */
  public readonly reports: ReportsClient;

  /**
   * Email API v2 resource
   */
  public readonly email: EmailClient;

  /**
   * Custom Attributes resource
   */
  public readonly customAttributes: CustomAttributesClient;

  constructor(config: CakemailClientConfig) {
    const baseURL = config.baseURL || 'https://api.cakemail.dev';

    // Initialize token manager
    this.tokenManager = new TokenManager(
      config.email,
      config.password,
      baseURL
    );

    // Initialize HTTP client
    this.httpClient = new HttpClient({
      baseURL,
      tokenManager: this.tokenManager,
      timeout: config.timeout,
      maxRetries: config.maxRetries,
    });

    // Initialize resource clients
    this.accounts = new AccountsClient(this.httpClient);
    this.contacts = new ContactsClient(this.httpClient);
    this.lists = new ListsClient(this.httpClient);
    this.campaigns = new CampaignsClient(this.httpClient);
    this.webhooks = new WebhooksClient(this.httpClient);
    this.segments = new SegmentsClient(this.httpClient);
    this.reports = new ReportsClient(this.httpClient);
    this.email = new EmailClient(this.httpClient);
    this.customAttributes = new CustomAttributesClient(this.httpClient);
  }

  /**
   * Authenticate and get access token
   * This is called automatically on first API request
   */
  async authenticate(): Promise<void> {
    await this.tokenManager.authenticate();
  }

  /**
   * Clear cached authentication token
   * Forces re-authentication on next API request
   */
  clearAuthCache(): void {
    this.tokenManager.clearCache();
  }

  /**
   * Get current token information (for debugging)
   */
  getTokenInfo(): { isValid: boolean; expiresAt?: number; scope?: string } {
    return this.tokenManager.getTokenInfo();
  }
}
