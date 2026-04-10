/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountOwnerUser } from './AccountOwnerUser';
import type { Address } from './Address';
import type { Domains } from './Domains';
import type { UsageLimits } from './UsageLimits';
export type CreateAccount = {
    /**
     * Account display name
     */
    name: string;
    /**
     * Mailing address of the account
     */
    address?: Address;
    /**
     * User to set as account owner
     */
    account_owner?: AccountOwnerUser;
    /**
     * Fax number
     */
    fax?: string;
    /**
     * Phone number
     */
    phone?: string;
    /**
     * Account website URL
     */
    website?: string;
    /**
     * Account usage limits and feature flags
     */
    usage_limits?: UsageLimits;
    /**
     * Custom domain configuration
     */
    domains?: Domains;
    /**
     * Whether this is a trial account
     */
    trial?: boolean;
    /**
     * Whether this is a partner account
     */
    partner?: boolean;
};

