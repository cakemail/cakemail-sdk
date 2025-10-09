/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AdditionalEmailHeader } from './AdditionalEmailHeader';
import type { Attachment } from './Attachment';
import type { EmailAPIEmailContent } from './EmailAPIEmailContent';
import type { EmailTracking } from './EmailTracking';
import type { SenderAndName } from './SenderAndName';
export type SubmitEmail = {
    sender: SenderAndName;
    content: EmailAPIEmailContent;
    /**
     * Recipient's email address
     */
    email?: string;
    /**
     * List ID
     */
    list_id?: number;
    /**
     * Contact ID.
     */
    contact_id?: number;
    /**
     * List of tags to apply to the email
     */
    tags?: Array<string>;
    tracking?: EmailTracking;
    /**
     * Custom mail headers
     */
    additional_headers?: Array<AdditionalEmailHeader>;
    attachment?: (Attachment | Array<Attachment>);
    /**
     * If set to true, the email will not be added to the list management system. This is only available to accounts with dedicated IPs.
     */
    without_list_management?: boolean;
};

