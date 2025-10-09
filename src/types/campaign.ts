import { TimestampFields } from './common';

/**
 * Campaign resource
 */
export interface Campaign extends TimestampFields {
  id: number;
  name: string;
  status: CampaignStatus;
  type: CampaignType;
  subject: string;
  preview_text?: string;
  sender_name: string;
  sender_email: string;
  reply_to?: string;
  list_ids: number[];
  segment_ids?: number[];
  content: CampaignContent;
  settings: CampaignSettings;
  scheduled_at?: string; // ISO 8601
  sent_at?: string; // ISO 8601
  statistics?: CampaignStatistics;
}

/**
 * Campaign status
 */
export enum CampaignStatus {
  Draft = 'draft',
  Scheduled = 'scheduled',
  Sending = 'sending',
  Sent = 'sent',
  Paused = 'paused',
  Cancelled = 'cancelled',
  Failed = 'failed',
}

/**
 * Campaign type
 */
export enum CampaignType {
  Regular = 'regular',
  ABTest = 'ab_test',
  Automated = 'automated',
  Transactional = 'transactional',
}

/**
 * Campaign content
 */
export interface CampaignContent {
  html?: string;
  text?: string;
  template_id?: number;
  dynamic_content?: Record<string, any>;
}

/**
 * Campaign settings
 */
export interface CampaignSettings {
  tracking_enabled: boolean;
  click_tracking: boolean;
  open_tracking: boolean;
  google_analytics?: GoogleAnalyticsSettings;
  social_sharing?: SocialSharingSettings;
  unsubscribe_settings?: UnsubscribeSettings;
}

/**
 * Google Analytics settings
 */
export interface GoogleAnalyticsSettings {
  enabled: boolean;
  campaign_name?: string;
  campaign_source?: string;
  campaign_medium?: string;
}

/**
 * Social sharing settings
 */
export interface SocialSharingSettings {
  enabled: boolean;
  platforms?: string[];
  share_text?: string;
}

/**
 * Unsubscribe settings
 */
export interface UnsubscribeSettings {
  show_preferences_link: boolean;
  custom_unsubscribe_page?: string;
  custom_message?: string;
}

/**
 * Campaign statistics
 */
export interface CampaignStatistics {
  campaign_id: number;
  recipients_count: number;
  delivered_count: number;
  opened_count: number;
  clicked_count: number;
  bounced_count: number;
  complained_count: number;
  unsubscribed_count: number;
  open_rate: number; // Percentage
  click_rate: number; // Percentage
  click_to_open_rate: number; // Percentage
  bounce_rate: number; // Percentage
  unsubscribe_rate: number; // Percentage
  revenue?: number;
}

/**
 * Create campaign request
 */
export interface CreateCampaignRequest {
  name: string;
  type?: CampaignType;
  subject: string;
  preview_text?: string;
  sender_name: string;
  sender_email: string;
  reply_to?: string;
  list_ids: number[];
  segment_ids?: number[];
  content: CampaignContent;
  settings?: Partial<CampaignSettings>;
}

/**
 * Update campaign request
 */
export interface UpdateCampaignRequest {
  name?: string;
  status?: CampaignStatus;
  subject?: string;
  preview_text?: string;
  sender_name?: string;
  sender_email?: string;
  reply_to?: string;
  list_ids?: number[];
  segment_ids?: number[];
  content?: CampaignContent;
  settings?: Partial<CampaignSettings>;
}

/**
 * Schedule campaign request
 */
export interface ScheduleCampaignRequest {
  scheduled_at?: string; // ISO 8601 - if not provided, schedule for immediate sending
  timezone?: string;
}

/**
 * Campaign filters
 */
export interface CampaignFilters {
  status?: CampaignStatus;
  type?: CampaignType;
  search?: string;
  date_from?: string;
  date_to?: string;
}

/**
 * A/B test settings
 */
export interface ABTestSettings {
  enabled: boolean;
  test_type: ABTestType;
  variants: ABTestVariant[];
  winner_criteria: WinnerCriteria;
  sample_size: number; // Percentage
  test_duration: number; // Hours
}

/**
 * A/B test type
 */
export enum ABTestType {
  Subject = 'subject',
  SenderName = 'sender_name',
  Content = 'content',
}

/**
 * A/B test variant
 */
export interface ABTestVariant {
  name: string;
  subject?: string;
  sender_name?: string;
  content?: CampaignContent;
  allocation: number; // Percentage
}

/**
 * Winner criteria
 */
export enum WinnerCriteria {
  OpenRate = 'open_rate',
  ClickRate = 'click_rate',
  ClickToOpenRate = 'click_to_open_rate',
  Revenue = 'revenue',
}
