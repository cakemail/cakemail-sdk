/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPIEventType } from './EmailAPIEventType';
export type EmailAPILogResponse = {
    /**
     * Log entry ID
     */
    id: string;
    /**
     * Type of event
     */
    type: EmailAPIEventType;
    /**
     * ID of the email
     */
    email_id: string;
    /**
     * Time of the event
     */
    time: (number | string);
    /**
     * Recipient email address
     */
    email?: string;
    /**
     * Email subject line
     */
    subject?: string;
    /**
     * Email delivery provider
     */
    provider?: string;
    /**
     * Tags associated with the email
     */
    tags?: Array<string>;
    /**
     * Sender display name
     */
    sender_name?: string;
    /**
     * Sender email address
     */
    sender_email?: string;
    /**
     * Additional metadata for the event
     */
    metadata?: Record<string, any>;
};

