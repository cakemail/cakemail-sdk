/**
 * Webhook event types supported by Cakemail
 */
export type WebhookEventType =
  // User events
  | 'User.LoggedIn'
  // Account events
  | 'Account.Created'
  | 'Account.Updated'
  | 'Account.Deleted'
  // Contact events
  | 'Contact.Added'
  | 'Contact.Updated'
  | 'Contact.Unsubscribed'
  | 'Contact.Deleted'
  // Email events
  | 'Email.Sent'
  | 'Email.Delivered'
  | 'Email.Opened'
  | 'Email.Clicked'
  | 'Email.Bounced'
  | 'Email.SpamReport'
  // Campaign events
  | 'Campaign.Sent'
  | 'Campaign.Delivered'
  | 'Campaign.Opened'
  | 'Campaign.Clicked';

/**
 * Rate limit period for webhook delivery
 */
export type RateLimitPeriod = 'second' | 'minute' | 'hour' | 'day';

/**
 * Webhook signature configuration
 */
export interface WebhookSignature {
  key: string;
  hash_function: 'sha256';
}

/**
 * Webhook status
 */
export type WebhookStatus = 'active' | 'archived';

/**
 * Webhook data model
 */
export interface Webhook {
  id: string;
  status: WebhookStatus;
  event: WebhookEventType;
  url: string;
  archived_at: string | null;
  rate_limit?: number;
  rate_limit_period?: RateLimitPeriod;
}

/**
 * Webhook creation request
 */
export interface CreateWebhookRequest {
  event: WebhookEventType;
  url: string;
  rate_limit?: number;
  rate_limit_period?: RateLimitPeriod;
}

/**
 * Webhook update request
 */
export interface UpdateWebhookRequest {
  event?: WebhookEventType;
  url?: string;
  rate_limit?: number;
  rate_limit_period?: RateLimitPeriod;
}

/**
 * Webhook create response (without signature)
 * Note: The POST /webhooks endpoint only returns id and data.
 * Use GET /webhooks/{id} to retrieve the signature.
 */
export interface CreateWebhookResponse {
  id: string;
  data: Webhook;
}

/**
 * Webhook response with signature (from GET endpoint)
 */
export interface WebhookResponse {
  id: string;
  signature: WebhookSignature;
  data: Webhook;
}

/**
 * List webhooks query parameters
 */
export interface ListWebhooksParams {
  page?: number;
  per_page?: number;
  with_archived?: boolean;
  with_count?: boolean;
  account_id?: number;
}

/**
 * Webhook payload structure
 */
export interface WebhookPayload<T = any> {
  event: WebhookEventType;
  account_id: number;
  ip?: string;
  user?: {
    id: number | null;
    email: string | null;
    account_id: number | null;
  };
  created_on: number;
  data: T;
}

/**
 * Email event data
 */
export interface EmailEventData {
  message_id: string;
  recipient: string;
  timestamp: number;
  campaign_id?: number;
  user_agent?: string;
  ip_address?: string;
  url?: string; // For click events
  bounce_type?: 'hard' | 'soft';
  bounce_reason?: string;
}

/**
 * Contact event data
 */
export interface ContactEventData {
  contact_id: number;
  email: string;
  list_id?: number;
  fields?: Record<string, any>;
}

/**
 * Campaign event data
 */
export interface CampaignEventData {
  campaign_id: number;
  name: string;
  status: string;
  sent_count?: number;
  delivered_count?: number;
}
