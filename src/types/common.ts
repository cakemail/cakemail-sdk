/**
 * Common types shared across all resources
 */

/**
 * Paginated API response
 */
export interface PaginatedResponse<T> {
  data: T[];
  total: number;
  page: number;
  per_page: number;
  next_page: string | null;
  previous_page: string | null;
}

/**
 * Common query parameters for list operations
 */
export interface ListQueryParams {
  page?: number;
  per_page?: number;
  sort?: string;
  filter?: Record<string, any>;
}

/**
 * Options for API operations
 */
export interface OperationOptions {
  /**
   * Account ID for multi-tenant operations
   * If provided, appends ?account_id={id} to the request
   */
  accountId?: number;
}

/**
 * Common timestamp fields
 */
export interface TimestampFields {
  created_on: string; // ISO 8601 datetime
  updated_on: string; // ISO 8601 datetime
}

/**
 * Resource status enum values
 */
export enum ResourceStatus {
  Active = 'active',
  Inactive = 'inactive',
  Suspended = 'suspended',
  Deleted = 'deleted',
}

/**
 * API error response structure
 */
export interface APIErrorResponse {
  error: string;
  message: string;
  status_code: number;
  errors?: Record<string, string[]>; // Validation errors
}

/**
 * Multi-tenant query parameters
 */
export interface MultiTenantParams {
  account_id?: number;
}
