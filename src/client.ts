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

// Import configuration bridge
import { configureOpenAPI } from './configure';

// Import generated services
import {
  AccountService,
  ActionService,
  CampaignBlueprintService,
  CampaignService,
  ContactService,
  CustomAttributeService,
  DkimService,
  DomainService,
  EmailApiService,
  FormService,
  InterestService,
  LinksService,
  ListService,
  LogoService,
  LogService,
  ReportService,
  SegmentService,
  SenderService,
  SubAccountService,
  SuppressedEmailService,
  SystemEmailService,
  TagsService,
  TaskService,
  TemplateService,
  TokenService,
  TransactionalEmailService,
  UserService,
  WebhookService,
  WorkflowBlueprintService,
  WorkflowService,
} from './generated';

/**
 * Cakemail SDK client configuration
 */
export interface CakemailClientConfig {
  /**
   * Cakemail account email (required if using email/password auth)
   */
  email?: string;

  /**
   * Cakemail account password (required if using email/password auth)
   */
  password?: string;

  /**
   * Pre-existing access token (alternative to email/password)
   * Use this if you already have a valid access token from an external OAuth flow
   */
  accessToken?: string;

  /**
   * Pre-existing refresh token (optional, used with accessToken)
   * If provided, the SDK can automatically refresh expired access tokens
   */
  refreshToken?: string;

  /**
   * Token expiration time in seconds (optional, used with accessToken)
   * Defaults to 3600 (1 hour) if not provided
   */
  expiresIn?: number;

  /**
   * Token scope (optional, used with accessToken)
   * Defaults to 'read write' if not provided
   */
  scope?: string;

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
 * @example Email/Password Authentication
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
 * ```
 *
 * @example Access Token Authentication
 * ```typescript
 * // Use existing access token (e.g., from external OAuth flow)
 * const client = new CakemailClient({
 *   accessToken: 'your-access-token',
 *   refreshToken: 'your-refresh-token', // Optional but recommended
 *   expiresIn: 3600 // Optional, defaults to 3600
 * });
 *
 * // Use the client normally
 * const campaigns = await client.campaigns.list();
 * ```
 *
 * @example Multi-tenant Access
 * ```typescript
 * // Access child account data
 * const childContacts = await client.contacts.list(
 *   { status: 'active' },
 *   { accountId: 123 }
 * );
 * ```
 */
export class CakemailClient {
  private tokenManager: TokenManager;
  private httpClient: HttpClient;

  // Legacy resource clients (kept for backward compatibility)
  /**
   * Accounts resource (legacy)
   * @deprecated Use generated services instead: accountService, subAccountService
   */
  public readonly accounts: AccountsClient;

  /**
   * Contacts resource (legacy)
   * @deprecated Use generated services instead: contactService
   */
  public readonly contacts: ContactsClient;

  /**
   * Lists resource (legacy)
   * @deprecated Use generated services instead: listService
   */
  public readonly lists: ListsClient;

  /**
   * Campaigns resource (legacy)
   * @deprecated Use generated services instead: campaignService
   */
  public readonly campaigns: CampaignsClient;

  /**
   * Webhooks resource (legacy)
   * @deprecated Use generated services instead: webhookService
   */
  public readonly webhooks: WebhooksClient;

  /**
   * Segments resource (legacy)
   * @deprecated Use generated services instead: segmentService
   */
  public readonly segments: SegmentsClient;

  /**
   * Reports resource (legacy)
   * @deprecated Use generated services instead: reportService
   */
  public readonly reports: ReportsClient;

  /**
   * Email API v2 resource (legacy)
   * @deprecated Use generated services instead: emailApiService
   */
  public readonly email: EmailClient;

  /**
   * Custom Attributes resource (legacy)
   * @deprecated Use generated services instead: customAttributeService
   */
  public readonly customAttributes: CustomAttributesClient;

  // Generated services with 100% API coverage
  /** Account management */
  public readonly accountService = AccountService;
  /** Workflow actions */
  public readonly actionService = ActionService;
  /** Campaign templates */
  public readonly campaignBlueprintService = CampaignBlueprintService;
  /** Campaign operations */
  public readonly campaignService = CampaignService;
  /** Contact management */
  public readonly contactService = ContactService;
  /** Custom fields */
  public readonly customAttributeService = CustomAttributeService;
  /** DKIM key management */
  public readonly dkimService = DkimService;
  /** Domain configuration */
  public readonly domainService = DomainService;
  /** Email API v2 */
  public readonly emailApiService = EmailApiService;
  /** Form management */
  public readonly formService = FormService;
  /** Contact interests */
  public readonly interestService = InterestService;
  /** Link tracking */
  public readonly linksService = LinksService;
  /** List management */
  public readonly listService = ListService;
  /** Brand logos */
  public readonly logoService = LogoService;
  /** Activity logs */
  public readonly logService = LogService;
  /** Analytics and reports */
  public readonly reportService = ReportService;
  /** Segmentation */
  public readonly segmentService = SegmentService;
  /** Sender management */
  public readonly senderService = SenderService;
  /** Sub-account operations */
  public readonly subAccountService = SubAccountService;
  /** Suppression list */
  public readonly suppressedEmailService = SuppressedEmailService;
  /** System email config */
  public readonly systemEmailService = SystemEmailService;
  /** Contact tagging */
  public readonly tagsService = TagsService;
  /** Async task monitoring */
  public readonly taskService = TaskService;
  /** Email templates */
  public readonly templateService = TemplateService;
  /** Authentication tokens */
  public readonly tokenService = TokenService;
  /** Transactional email templates */
  public readonly transactionalEmailService = TransactionalEmailService;
  /** User management */
  public readonly userService = UserService;
  /** Webhook management */
  public readonly webhookService = WebhookService;
  /** Workflow templates */
  public readonly workflowBlueprintService = WorkflowBlueprintService;
  /** Workflow management */
  public readonly workflowService = WorkflowService;

  constructor(config: CakemailClientConfig) {
    const baseURL = config.baseURL || 'https://api.cakemail.dev';

    // Initialize token manager with new config interface
    this.tokenManager = new TokenManager({
      email: config.email,
      password: config.password,
      accessToken: config.accessToken,
      refreshToken: config.refreshToken,
      expiresIn: config.expiresIn,
      scope: config.scope,
      baseURL,
    });

    // Configure generated services to use TokenManager
    configureOpenAPI(this.tokenManager, baseURL);

    // Initialize HTTP client
    this.httpClient = new HttpClient({
      baseURL,
      tokenManager: this.tokenManager,
      timeout: config.timeout,
      maxRetries: config.maxRetries,
    });

    // Initialize legacy resource clients (for backward compatibility)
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
