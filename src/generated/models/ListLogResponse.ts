/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EventTypeResponse } from './EventTypeResponse';
import type { SubscriptionTypeResponse } from './SubscriptionTypeResponse';
import type { UserInfo } from './UserInfo';
export type ListLogResponse = {
    id?: number;
    contact_id?: number;
    email?: string;
    type?: EventTypeResponse;
    timestamp?: number;
    occurrences?: number;
    user_agent?: UserInfo;
    campaign_id?: number;
    clickthru_url?: string;
    dsn_message?: string;
    unsub_reason?: string;
    subscription_type?: SubscriptionTypeResponse;
};

