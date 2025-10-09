/**
 * Segment types
 */

/**
 * Segment condition operator
 */
export type SegmentOperator = 'AND' | 'OR';

/**
 * Segment rule operator
 */
export type SegmentRuleOperator =
  | 'equals'
  | 'not_equals'
  | 'contains'
  | 'not_contains'
  | 'greater_than'
  | 'less_than'
  | 'greater_than_or_equal'
  | 'less_than_or_equal'
  | 'exists'
  | 'not_exists'
  | 'in'
  | 'not_in';

/**
 * Segment rule
 */
export interface SegmentRule {
  field: string;
  operator: SegmentRuleOperator;
  value?: any;
}

/**
 * Segment conditions (can be nested)
 */
export interface SegmentConditions {
  operator: SegmentOperator;
  rules: (SegmentRule | SegmentConditions)[];
}

/**
 * Segment entity
 */
export interface Segment {
  id: number;
  list_id: number;
  name: string;
  description?: string;
  conditions: SegmentConditions;
  contact_count?: number;
  created_at: string;
  updated_at: string;
}

/**
 * Create segment request
 */
export interface CreateSegmentRequest {
  name: string;
  description?: string;
  conditions: SegmentConditions;
}

/**
 * Update segment request
 */
export interface UpdateSegmentRequest {
  name?: string;
  description?: string;
  conditions?: SegmentConditions;
}
