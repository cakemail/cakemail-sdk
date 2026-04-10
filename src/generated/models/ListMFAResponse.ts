/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { MFAResponse } from './MFAResponse';
import type { Pagination } from './Pagination';
export type ListMFAResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of MFA methods
     */
    data: Array<MFAResponse>;
};

