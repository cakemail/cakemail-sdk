/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountOwnerUser } from './AccountOwnerUser';
import type { Address } from './Address';
import type { Domains } from './Domains';
import type { UsageLimits } from './UsageLimits';
export type CreateAccount = {
    name: string;
    address?: Address;
    account_owner?: AccountOwnerUser;
    fax?: string;
    phone?: string;
    website?: string;
    usage_limits?: UsageLimits;
    domains?: Domains;
    trial?: boolean;
    partner?: boolean;
};

