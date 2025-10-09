/**
 * Custom Attribute types
 */

/**
 * Custom attribute type
 */
export type CustomAttributeType = 'text' | 'number' | 'date' | 'datetime' | 'boolean';

/**
 * Custom attribute
 */
export interface CustomAttribute {
  name: string;
  type: CustomAttributeType;
  created_at: string;
  updated_at: string;
}

/**
 * Create custom attribute request
 */
export interface CreateCustomAttributeRequest {
  name: string;
  type: CustomAttributeType;
}

/**
 * Custom attribute filters
 */
export interface CustomAttributeFilters {
  page?: number;
  per_page?: number;
  with_count?: boolean;
}
