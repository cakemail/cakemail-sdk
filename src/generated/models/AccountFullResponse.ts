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
    id: string;
    lineage: string;
    status: AccountStatus;
    name?: string;
    address: AddressResponse;
    account_owner: AccountOwnerResponse;
    fax?: string;
    phone?: string;
    website?: string;
    logo: string;
    usage_limits: UsageLimitsResponse;
    last_activity_on: number;
    created_on: number;
    partner: boolean;
    organization: boolean;
    stripe_customer_id?: string;
    overrides: AccountOverrides;
    metadata?: Record<string, any>;
};

