/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountOwner } from './AccountOwner';
import type { Address } from './Address';
import type { Domains } from './Domains';
export type PatchSelfAccount = {
    address?: Address;
    name?: string;
    account_owner?: AccountOwner;
    fax?: string;
    phone?: string;
    domains?: Domains;
    website?: string;
};

