/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountOwnerResponse } from './AccountOwnerResponse';
import type { AccountStatus } from './AccountStatus';
import type { UsageLimitsResponse } from './UsageLimitsResponse';
export type AccountSummaryResponse = {
    /**
     * Unique account identifier
     */
    id: string;
    /**
     * Hierarchical path showing account parentage
     */
    lineage: string;
    /**
     * Account status
     */
    status: AccountStatus;
    /**
     * Whether this account has partner privileges
     */
    partner: boolean;
    /**
     * Account display name
     */
    name?: string;
    /**
     * Owner user of this account
     */
    account_owner: AccountOwnerResponse;
    /**
     * Plan limits and feature flags
     */
    usage_limits: UsageLimitsResponse;
    /**
     * Account creation timestamp (Unix epoch)
     */
    created_on: number;
    /**
     * Stripe customer ID for billing
     */
    stripe_customer_id?: string;
    /**
     * Account expiration timestamp (Unix epoch)
     */
    expires_on?: number;
};

