/**
 * Common types
 */
export {
  PaginatedResponse,
  ListQueryParams,
  OperationOptions,
  TimestampFields,
  ResourceStatus,
  APIErrorResponse,
  MultiTenantParams,
} from './common';

/**
 * Account types
 */
export {
  Account,
  AccountType,
  AccountSettings,
  AccountAddress,
  BillingSettings,
  SendingSettings,
  NotificationSettings,
  CreateAccountRequest,
  UpdateAccountRequest,
  AccountFilters,
} from './account';

/**
 * Contact types
 */
export {
  Contact,
  ContactStatus,
  ContactConsent,
  ConsentStatus,
  ContactAddress,
  CreateContactRequest,
  UpdateContactRequest,
  ContactFilters,
  BulkContactOperation,
  BulkOperationType,
  BulkOperationResult,
} from './contact';

/**
 * List types
 */
export {
  List,
  ListSettings,
  CustomField,
  CustomFieldType,
  FieldValidation,
  CreateListRequest,
  UpdateListRequest,
  ListFilters,
  ListStatistics,
} from './list';

/**
 * Campaign types
 */
export {
  Campaign,
  CampaignStatus,
  CampaignType,
  CampaignContent,
  CampaignSettings,
  GoogleAnalyticsSettings,
  SocialSharingSettings,
  UnsubscribeSettings,
  CampaignStatistics,
  CreateCampaignRequest,
  UpdateCampaignRequest,
  ScheduleCampaignRequest,
  CampaignFilters,
  ABTestSettings,
  ABTestType,
  ABTestVariant,
  WinnerCriteria,
} from './campaign';

/**
 * Webhook types
 */
export {
  WebhookEventType,
  RateLimitPeriod,
  WebhookSignature,
  WebhookStatus,
  Webhook,
  CreateWebhookRequest,
  UpdateWebhookRequest,
  CreateWebhookResponse,
  WebhookResponse,
  ListWebhooksParams,
  WebhookPayload,
  EmailEventData,
  ContactEventData,
  CampaignEventData,
} from './webhook';

/**
 * Segment types
 */
export {
  Segment,
  SegmentOperator,
  SegmentRuleOperator,
  SegmentRule,
  SegmentConditions,
  CreateSegmentRequest,
  UpdateSegmentRequest,
} from './segment';

/**
 * Report types
 */
export {
  CampaignStats,
  CampaignLinkStats,
  ListStats,
  AccountStats,
  CampaignReportExport,
  CreateCampaignReportExportRequest,
  ReportQueryParams,
} from './report';

/**
 * Email API v2 types
 */
export {
  EmailRecipient,
  EmailAttachment,
  EmailPersonalization,
  SubmitEmailRequest,
  EmailStatus,
  Email,
  SubmitEmailResponse,
  RenderEmailParams,
} from './email';

/**
 * Custom Attribute types
 */
export {
  CustomAttributeType,
  CustomAttribute,
  CreateCustomAttributeRequest,
  CustomAttributeFilters,
} from './custom-attribute';
