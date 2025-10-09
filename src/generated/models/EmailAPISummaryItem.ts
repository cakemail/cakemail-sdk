/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPIEventType } from './EmailAPIEventType';
export type EmailAPISummaryItem = {
    email_id: string;
    status: EmailAPIEventType;
    email: string;
    subject?: string;
    tags?: Array<string>;
    provider?: string;
    submitted_time: (number | string);
    delivered_time?: (number | string);
    first_open_time?: (number | string);
    first_click_time?: (number | string);
    first_engagement_time?: (number | string);
    last_engagement_time?: (number | string);
    unsubscribed?: boolean;
    global_unsubscribed?: boolean;
    soft_bounce?: boolean;
    hard_bounce?: boolean;
    reported_as_spam?: boolean;
    open?: number;
    click?: number;
};

