/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Pagination } from './Pagination';
import type { SuppressedEmailsExportResponse } from './SuppressedEmailsExportResponse';
export type ListSuppressedEmailsExportsResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of suppressed emails exports
     */
    data: Array<SuppressedEmailsExportResponse>;
};

