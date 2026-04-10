/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactsExportFullResponse } from './ContactsExportFullResponse';
import type { Pagination } from './Pagination';
export type ContactsExportsResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of contact exports
     */
    data: Array<ContactsExportFullResponse>;
};

