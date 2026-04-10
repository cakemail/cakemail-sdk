/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CustomAttributesDataResponse } from './CustomAttributesDataResponse';
export type ContactFullResponse = {
    /**
     * Unique contact identifier
     */
    id: number;
    /**
     * Contact email address
     */
    email: string;
    /**
     * Subscription status: active, unsubscribed, or deleted
     */
    status: string;
    /**
     * Subscription timestamp (Unix epoch)
     */
    subscribed_on: number;
    /**
     * Type of last bounce (none, soft, or hard)
     */
    last_bounce_type: string;
    /**
     * Total number of bounces for this contact
     */
    bounces_count: number;
    /**
     * Custom attribute name-value pairs
     */
    custom_attributes: Array<CustomAttributesDataResponse>;
    /**
     * Tags assigned to this contact
     */
    tags?: Array<string>;
    /**
     * Interests assigned to this contact
     */
    interests?: Array<string>;
};

