/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListLogsExportFullResponse } from './ListLogsExportFullResponse';
import type { Pagination } from './Pagination';
export type ListLogsExportsResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of list log exports
     */
    data: Array<ListLogsExportFullResponse>;
};

