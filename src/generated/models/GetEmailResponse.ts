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
    email_id: string;
    status: EmailAPIEventType;
    email: string;
    provider?: string;
    submitted_time: number;
    unsubscribed?: boolean;
    global_unsubscribed?: boolean;
    soft_bounced?: boolean;
    hard_bounced?: boolean;
    reported_as_spam?: boolean;
    open?: number;
    click?: number;
    list_id?: number;
    tags?: Array<string>;
    sender: EmailSenderResponse;
    content: EmailContentResponse;
    tracking: EmailTrackingResponse;
    additional_headers?: Array<AdditionalEmailHeader>;
    thumbnail_url?: string;
};

