import { TimestampFields, ResourceStatus } from './common';

/**
 * Account resource
 */
export interface Account extends TimestampFields {
  id: number;
  name: string;
  primary_email: string;
  status: ResourceStatus;
  account_type: AccountType;
  parent_account_id: number | null;
  language: string;
  timezone: string;
  currency: string;
  settings: AccountSettings;
}

/**
 * Account type
 */
export enum AccountType {
  Parent = 'parent',
  Child = 'child',
  Standalone = 'standalone',
}

/**
 * Account settings
 */
export interface AccountSettings {
  company_name?: string;
  website?: string;
  phone?: string;
  address?: AccountAddress;
  billing?: BillingSettings;
  sending?: SendingSettings;
  notifications?: NotificationSettings;
}

/**
 * Account address
 */
export interface AccountAddress {
  address_line1?: string;
  address_line2?: string;
  city?: string;
  state_province?: string;
  postal_code?: string;
  country?: string;
}

/**
 * Billing settings
 */
export interface BillingSettings {
  billing_email?: string;
  payment_method?: string;
  billing_cycle?: string;
}

/**
 * Sending settings
 */
export interface SendingSettings {
  default_from_name?: string;
  default_from_email?: string;
  default_reply_to?: string;
  tracking_enabled?: boolean;
  click_tracking?: boolean;
  open_tracking?: boolean;
}

/**
 * Notification settings
 */
export interface NotificationSettings {
  email_notifications?: boolean;
  notification_email?: string;
  campaign_completion?: boolean;
  daily_summary?: boolean;
}

/**
 * Create account request
 */
export interface CreateAccountRequest {
  name: string;
  primary_email: string;
  password?: string; // For new user accounts
  account_type?: AccountType;
  parent_account_id?: number;
  language?: string;
  timezone?: string;
  currency?: string;
  settings?: Partial<AccountSettings>;
}

/**
 * Update account request
 */
export interface UpdateAccountRequest {
  name?: string;
  primary_email?: string;
  status?: ResourceStatus;
  language?: string;
  timezone?: string;
  currency?: string;
  settings?: Partial<AccountSettings>;
}

/**
 * Account list filters
 */
export interface AccountFilters {
  status?: ResourceStatus;
  account_type?: AccountType;
  parent_account_id?: number;
  search?: string; // Search by name or email
}
