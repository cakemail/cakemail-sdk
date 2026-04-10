/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EventTypeResponse } from './EventTypeResponse';
import type { UserInfo } from './UserInfo';
export type CampaignLogResponse = {
    /**
     * Log entry ID
     */
    id: number;
    /**
     * ID of the contact
     */
    contact_id: number;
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
     * URL that was clicked
     */
    clickthru_url?: string;
    /**
     * User agent details
     */
    user_agent?: UserInfo;
};

