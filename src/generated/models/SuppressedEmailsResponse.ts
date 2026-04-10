/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Pagination } from './Pagination';
import type { SuppressedEmailResponse } from './SuppressedEmailResponse';
export type SuppressedEmailsResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of suppressed emails
     */
    data: Array<SuppressedEmailResponse>;
};

