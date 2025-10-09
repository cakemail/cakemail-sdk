/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPIEventType } from './EmailAPIEventType';
export type EmailAPILogResponse = {
    id: string;
    type: EmailAPIEventType;
    email_id: string;
    time: (number | string);
    email?: string;
    subject?: string;
    provider?: string;
    tags?: Array<string>;
    sender_name?: string;
    sender_email?: string;
    metadata?: Record<string, any>;
};

