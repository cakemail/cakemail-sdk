/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EventType } from './EventType';
import type { RateLimitPeriod } from './RateLimitPeriod';
import type { WebhookStatus } from './WebhookStatus';
export type api__services__webhooks__schemas__Webhook = {
    id?: string;
    status?: WebhookStatus;
    event?: EventType;
    url?: string;
    archived_at?: number;
    rate_limit?: number;
    rate_limit_period?: RateLimitPeriod;
};

