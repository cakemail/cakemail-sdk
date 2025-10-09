/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountOwnerResponse } from './AccountOwnerResponse';
import type { AccountStatus } from './AccountStatus';
import type { UsageLimitsResponse } from './UsageLimitsResponse';
export type AccountSummaryResponse = {
    id: string;
    lineage: string;
    status: AccountStatus;
    partner: boolean;
    name?: string;
    account_owner: AccountOwnerResponse;
    usage_limits: UsageLimitsResponse;
    created_on: number;
    stripe_customer_id?: string;
    expires_on?: number;
};

