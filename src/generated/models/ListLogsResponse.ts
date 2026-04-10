/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListLogResponse } from './ListLogResponse';
import type { Pagination } from './Pagination';
export type ListLogsResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of contact list log entries
     */
    data: Array<ListLogResponse>;
};

