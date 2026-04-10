/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AdditionalEmailHeader } from './AdditionalEmailHeader';
import type { Attachment } from './Attachment';
import type { EmailContent } from './EmailContent';
import type { EmailTracking } from './EmailTracking';
import type { SenderAndName } from './SenderAndName';
export type Email = {
    /**
     * Recipient's email address
     */
    email: string;
    /**
     * Allows the grouping multiple transactional emails for analytics
     */
    group_id?: number;
    /**
     * Tracking options for opens and clicks
     */
    tracking?: EmailTracking;
    /**
     * Sender name and email address
     */
    sender: SenderAndName;
    /**
     * Custom mail headers
     */
    additional_headers?: Array<AdditionalEmailHeader>;
    /**
     * One or more file attachments
     */
    attachment?: (Attachment | Array<Attachment>);
    /**
     * Email content (subject, HTML, text, or template)
     */
    content: EmailContent;
    /**
     * Queue ID
     */
    queue?: number;
};

