/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EventTypeResponse } from './EventTypeResponse';
import type { SubscriptionTypeResponse } from './SubscriptionTypeResponse';
import type { UserInfo } from './UserInfo';
export type ListLogResponse = {
    /**
     * Log entry ID
     */
    id?: number;
    /**
     * ID of the contact
     */
    contact_id?: number;
    /**
     * Contact email address
     */
    email?: string;
    /**
     * Type of event
     */
    type?: EventTypeResponse;
    /**
     * Unix timestamp of the event
     */
    timestamp?: number;
    /**
     * Number of times this event occurred
     */
    occurrences?: number;
    /**
     * User agent details
     */
    user_agent?: UserInfo;
    /**
     * ID of the associated campaign
     */
    campaign_id?: number;
    /**
     * URL that was clicked
     */
    clickthru_url?: string;
    /**
     * Delivery status notification message
     */
    dsn_message?: string;
    /**
     * Reason given for unsubscribing
     */
    unsub_reason?: string;
    /**
     * Type of subscription event
     */
    subscription_type?: SubscriptionTypeResponse;
};

