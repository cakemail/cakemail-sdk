/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Cursor } from './Cursor';
export type PaginationWithCursor = {
    /**
     * Current page number
     */
    page?: number;
    /**
     * Number of items per page
     */
    per_page?: number;
    /**
     * Total number of items
     */
    count?: number;
    /**
     * Cursor for pagination
     */
    cursor?: Cursor;
};

