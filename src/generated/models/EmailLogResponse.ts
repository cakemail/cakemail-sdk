/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AdditionalEmailHeader } from './AdditionalEmailHeader';
import type { EventTypeResponse } from './EventTypeResponse';
import type { UserInfo } from './UserInfo';
export type EmailLogResponse = {
    type?: EventTypeResponse;
    timestamp?: number;
    email?: string;
    email_id?: number;
    group_id?: number;
    user_agent?: UserInfo;
    clickthru_url?: string;
    dsn_message?: string;
    sender_name?: string;
    sender_email?: string;
    source_ip?: string;
    envelope_from?: string;
    additional_headers?: Array<AdditionalEmailHeader>;
};

