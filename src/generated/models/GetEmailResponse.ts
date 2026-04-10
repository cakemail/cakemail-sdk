/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AdditionalEmailHeader } from './AdditionalEmailHeader';
import type { EmailAPIEventType } from './EmailAPIEventType';
import type { EmailContentResponse } from './EmailContentResponse';
import type { EmailSenderResponse } from './EmailSenderResponse';
import type { EmailTrackingResponse } from './EmailTrackingResponse';
export type GetEmailResponse = {
    /**
     * Unique identifier of the email
     */
    email_id: string;
    /**
     * Current delivery status of the email
     */
    status: EmailAPIEventType;
    /**
     * Recipient email address
     */
    email: string;
    /**
     * Email delivery provider
     */
    provider?: string;
    /**
     * Submission timestamp as Unix epoch
     */
    submitted_time: number;
    /**
     * Whether recipient unsubscribed
     */
    unsubscribed?: boolean;
    /**
     * Whether recipient globally unsubscribed
     */
    global_unsubscribed?: boolean;
    /**
     * Whether the email soft bounced
     */
    soft_bounced?: boolean;
    /**
     * Whether the email hard bounced
     */
    hard_bounced?: boolean;
    /**
     * Whether the email was reported as spam
     */
    reported_as_spam?: boolean;
    /**
     * Number of times the email was opened
     */
    open?: number;
    /**
     * Number of link clicks in the email
     */
    click?: number;
    /**
     * ID of the contact list
     */
    list_id?: number;
    /**
     * Tags associated with the email
     */
    tags?: Array<string>;
    /**
     * Sender information
     */
    sender: EmailSenderResponse;
    /**
     * Email content details
     */
    content: EmailContentResponse;
    /**
     * Tracking configuration
     */
    tracking: EmailTrackingResponse;
    /**
     * Additional email headers
     */
    additional_headers?: Array<AdditionalEmailHeader>;
    /**
     * URL to the email thumbnail image
     */
    thumbnail_url?: string;
};

