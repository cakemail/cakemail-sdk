/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPIEventType } from './EmailAPIEventType';
export type EmailAPISummaryItem = {
    /**
     * ID of the email
     */
    email_id: string;
    /**
     * Current status of the email
     */
    status: EmailAPIEventType;
    /**
     * Recipient email address
     */
    email: string;
    /**
     * Email subject line
     */
    subject?: string;
    /**
     * Tags associated with the email
     */
    tags?: Array<string>;
    /**
     * Email delivery provider
     */
    provider?: string;
    /**
     * Time the email was submitted
     */
    submitted_time: (number | string);
    /**
     * Time the email was delivered
     */
    delivered_time?: (number | string);
    /**
     * Time of the first open
     */
    first_open_time?: (number | string);
    /**
     * Time of the first click
     */
    first_click_time?: (number | string);
    /**
     * Time of the first engagement (open or click)
     */
    first_engagement_time?: (number | string);
    /**
     * Time of the most recent engagement
     */
    last_engagement_time?: (number | string);
    /**
     * Whether the recipient unsubscribed
     */
    unsubscribed?: boolean;
    /**
     * Whether the recipient globally unsubscribed
     */
    global_unsubscribed?: boolean;
    /**
     * Whether the email soft bounced
     */
    soft_bounce?: boolean;
    /**
     * Whether the email hard bounced
     */
    hard_bounce?: boolean;
    /**
     * Whether the email was reported as spam
     */
    reported_as_spam?: boolean;
    /**
     * Total number of opens
     */
    open?: number;
    /**
     * Total number of clicks
     */
    click?: number;
};

