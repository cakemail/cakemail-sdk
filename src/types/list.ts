import { TimestampFields, ResourceStatus } from './common';

/**
 * List resource
 */
export interface List extends TimestampFields {
  id: number;
  name: string;
  status: ResourceStatus;
  description?: string;
  language?: string;
  sender_name?: string;
  sender_email?: string;
  subscribers_count: number;
  settings: ListSettings;
}

/**
 * List settings
 */
export interface ListSettings {
  double_optin?: boolean;
  welcome_email?: boolean;
  unsubscribe_confirmation?: boolean;
  notification_email?: string;
  notify_on_subscribe?: boolean;
  notify_on_unsubscribe?: boolean;
  custom_fields?: CustomField[];
}

/**
 * Custom field definition
 */
export interface CustomField {
  key: string;
  label: string;
  type: CustomFieldType;
  required: boolean;
  default_value?: any;
  options?: string[]; // For select/radio types
  validation?: FieldValidation;
}

/**
 * Custom field type
 */
export enum CustomFieldType {
  Text = 'text',
  Number = 'number',
  Date = 'date',
  Boolean = 'boolean',
  Select = 'select',
  MultiSelect = 'multi_select',
  Email = 'email',
  Phone = 'phone',
  Url = 'url',
}

/**
 * Field validation rules
 */
export interface FieldValidation {
  min_length?: number;
  max_length?: number;
  pattern?: string; // Regex pattern
  min_value?: number;
  max_value?: number;
}

/**
 * Create list request
 */
export interface CreateListRequest {
  name: string;
  description?: string;
  language?: string;
  sender_name?: string;
  sender_email?: string;
  settings?: Partial<ListSettings>;
}

/**
 * Update list request
 */
export interface UpdateListRequest {
  name?: string;
  status?: ResourceStatus;
  description?: string;
  language?: string;
  sender_name?: string;
  sender_email?: string;
  settings?: Partial<ListSettings>;
}

/**
 * List filters
 */
export interface ListFilters {
  status?: ResourceStatus;
  search?: string; // Search by name or description
}

/**
 * List statistics
 */
export interface ListStatistics {
  list_id: number;
  total_contacts: number;
  active_contacts: number;
  unsubscribed_contacts: number;
  bounced_contacts: number;
  complained_contacts: number;
  growth_rate: number; // Percentage
  churn_rate: number; // Percentage
}
