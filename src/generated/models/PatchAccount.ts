/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountOwner } from './AccountOwner';
import type { Address } from './Address';
import type { Domains } from './Domains';
import type { UsageLimits } from './UsageLimits';
export type PatchAccount = {
    address?: Address;
    name?: string;
    account_owner?: AccountOwner;
    fax?: string;
    phone?: string;
    domains?: Domains;
    website?: string;
    usage_limits?: UsageLimits;
    trial?: boolean;
    partner?: boolean;
    metadata?: Record<string, any>;
};

