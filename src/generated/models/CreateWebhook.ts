/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { RateLimitPeriod } from './RateLimitPeriod';
import type { WebhookEventType } from './WebhookEventType';
export type CreateWebhook = {
    event: WebhookEventType;
    url: string;
    rate_limit?: number;
    rate_limit_period?: RateLimitPeriod;
};

