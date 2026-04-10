/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AdditionalEmailHeader } from './AdditionalEmailHeader';
import type { EventTypeResponse } from './EventTypeResponse';
import type { UserInfo } from './UserInfo';
export type EmailLogResponse = {
    /**
     * Type of event
     */
    type?: EventTypeResponse;
    /**
     * Unix timestamp of the event
     */
    timestamp?: number;
    /**
     * Recipient email address
     */
    email?: string;
    /**
     * ID of the email
     */
    email_id?: number;
    /**
     * ID of the contact list
     */
    group_id?: number;
    /**
     * User agent details
     */
    user_agent?: UserInfo;
    /**
     * URL that was clicked
     */
    clickthru_url?: string;
    /**
     * Delivery status notification message
     */
    dsn_message?: string;
    /**
     * Sender display name
     */
    sender_name?: string;
    /**
     * Sender email address
     */
    sender_email?: string;
    /**
     * Source IP address
     */
    source_ip?: string;
    /**
     * Envelope sender address
     */
    envelope_from?: string;
    /**
     * Additional email headers
     */
    additional_headers?: Array<AdditionalEmailHeader>;
};

