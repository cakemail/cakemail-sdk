/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EventType } from './EventType';
import type { RateLimitPeriod } from './RateLimitPeriod';
export type CreateWebhook = {
    event: EventType;
    url: string;
    rate_limit?: number;
    rate_limit_period?: RateLimitPeriod;
};

