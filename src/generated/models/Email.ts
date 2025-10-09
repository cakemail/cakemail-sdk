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
    email: string;
    /**
     * Allows the grouping multiple transactional emails for analytics
     */
    group_id?: number;
    tracking?: EmailTracking;
    sender: SenderAndName;
    additional_headers?: Array<AdditionalEmailHeader>;
    attachment?: (Attachment | Array<Attachment>);
    content: EmailContent;
    /**
     * Queue ID
     */
    queue?: number;
};

