/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EventTypeResponse } from './EventTypeResponse';
import type { UserInfo } from './UserInfo';
export type CampaignLogResponse = {
    id: number;
    contact_id: number;
    email?: string;
    type?: EventTypeResponse;
    timestamp?: number;
    occurrences?: number;
    clickthru_url?: string;
    user_agent?: UserInfo;
};

