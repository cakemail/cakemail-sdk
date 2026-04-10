/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { RelayGroupId } from './RelayGroupId';
export type PatchEmailGroupIdResponse = {
    /**
     * Email group id
     */
    id: number;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the email group id was updated
     */
    updated?: boolean;
    /**
     * Updated email group id details
     */
    data: RelayGroupId;
};

