/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountOverrides } from './AccountOverrides';
import type { AccountOwnerResponse } from './AccountOwnerResponse';
import type { AccountStatus } from './AccountStatus';
import type { AddressResponse } from './AddressResponse';
import type { UsageLimitsResponse } from './UsageLimitsResponse';
export type AccountFullResponse = {
    /**
     * Unique account identifier
     */
    id: string;
    /**
     * Hierarchical path showing account parentage (e.g. "1-2-3")
     */
    lineage: string;
    /**
     * Account status
     */
    status: AccountStatus;
    /**
     * Account display name
     */
    name?: string;
    /**
     * Mailing address (required for CAN-SPAM compliance)
     */
    address: AddressResponse;
    /**
     * Owner user of this account
     */
    account_owner: AccountOwnerResponse;
    /**
     * Fax number
     */
    fax?: string;
    /**
     * Phone number
     */
    phone?: string;
    /**
     * Website URL
     */
    website?: string;
    /**
     * Account logo URL
     */
    logo: string;
    /**
     * Plan limits and feature flags
     */
    usage_limits: UsageLimitsResponse;
    /**
     * Last activity timestamp (Unix epoch)
     */
    last_activity_on: number;
    /**
     * Account creation timestamp (Unix epoch)
     */
    created_on: number;
    /**
     * Whether this account has partner privileges
     */
    partner: boolean;
    /**
     * Whether this account has been converted to an organization
     */
    organization: boolean;
    /**
     * Stripe customer ID for billing
     */
    stripe_customer_id?: string;
    /**
     * Account-level feature overrides
     */
    overrides: AccountOverrides;
    /**
     * Custom key-value metadata
     */
    metadata?: Record<string, any>;
};

