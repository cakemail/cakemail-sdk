/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountOwner } from './AccountOwner';
import type { Address } from './Address';
import type { Domains } from './Domains';
import type { UsageLimits } from './UsageLimits';
export type PatchAccount = {
    /**
     * Mailing address of the account
     */
    address?: Address;
    /**
     * Account display name
     */
    name?: string;
    /**
     * User to set as account owner
     */
    account_owner?: AccountOwner;
    /**
     * Fax number
     */
    fax?: string;
    /**
     * Phone number
     */
    phone?: string;
    /**
     * Custom domain configuration
     */
    domains?: Domains;
    /**
     * Account website URL
     */
    website?: string;
    /**
     * Account usage limits and feature flags
     */
    usage_limits?: UsageLimits;
    /**
     * Whether this is a trial account
     */
    trial?: boolean;
    /**
     * Whether this is a partner account
     */
    partner?: boolean;
    /**
     * Arbitrary metadata for the account
     */
    metadata?: Record<string, any>;
};

