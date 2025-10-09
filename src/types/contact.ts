import { TimestampFields, ResourceStatus } from './common';

/**
 * Contact resource
 */
export interface Contact extends TimestampFields {
  id: number;
  email: string;
  status: ContactStatus;
  consents: ContactConsent[];
  custom_attributes: Record<string, any>;
  language?: string;
  timezone?: string;
  tags?: string[];
  source?: string;
  first_name?: string;
  last_name?: string;
  company?: string;
  phone?: string;
  mobile?: string;
  fax?: string;
  website?: string;
  address?: ContactAddress;
}

/**
 * Contact status
 */
export enum ContactStatus {
  Active = 'active',
  Unsubscribed = 'unsubscribed',
  Bounced = 'bounced',
  Complained = 'complained',
  Deleted = 'deleted',
}

/**
 * Contact consent
 */
export interface ContactConsent {
  list_id: number;
  status: ConsentStatus;
  consented_on: string; // ISO 8601
  consent_source: string;
  ip_address?: string;
  user_agent?: string;
}

/**
 * Consent status
 */
export enum ConsentStatus {
  Subscribed = 'subscribed',
  Unsubscribed = 'unsubscribed',
  Pending = 'pending',
}

/**
 * Contact address
 */
export interface ContactAddress {
  address_line1?: string;
  address_line2?: string;
  city?: string;
  state_province?: string;
  postal_code?: string;
  country?: string;
}

/**
 * Create contact request
 */
export interface CreateContactRequest {
  email: string;
  list_id?: number; // Subscribe to list immediately
  custom_attributes?: Record<string, any>;
  language?: string;
  timezone?: string;
  tags?: string[];
  source?: string;
  first_name?: string;
  last_name?: string;
  company?: string;
  phone?: string;
  mobile?: string;
  fax?: string;
  website?: string;
  address?: ContactAddress;
}

/**
 * Update contact request
 */
export interface UpdateContactRequest {
  email?: string;
  status?: ContactStatus;
  custom_attributes?: Record<string, any>;
  language?: string;
  timezone?: string;
  tags?: string[];
  source?: string;
  first_name?: string;
  last_name?: string;
  company?: string;
  phone?: string;
  mobile?: string;
  fax?: string;
  website?: string;
  address?: ContactAddress;
}

/**
 * Contact list filters
 */
export interface ContactFilters {
  status?: ContactStatus;
  list_id?: number;
  tags?: string[];
  search?: string; // Search by email, name, etc.
  custom_attributes?: Record<string, any>;
}

/**
 * Bulk contact operation
 */
export interface BulkContactOperation {
  contact_ids: number[];
  operation: BulkOperationType;
  parameters?: Record<string, any>;
}

/**
 * Bulk operation type
 */
export enum BulkOperationType {
  Subscribe = 'subscribe',
  Unsubscribe = 'unsubscribe',
  Delete = 'delete',
  AddTags = 'add_tags',
  RemoveTags = 'remove_tags',
  UpdateAttributes = 'update_attributes',
}

/**
 * Bulk operation result
 */
export interface BulkOperationResult {
  success_count: number;
  failure_count: number;
  errors?: Array<{
    contact_id: number;
    error: string;
  }>;
}
