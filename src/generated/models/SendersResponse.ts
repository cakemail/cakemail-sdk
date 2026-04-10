/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Pagination } from './Pagination';
import type { SenderFullResponse } from './SenderFullResponse';
export type SendersResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of senders
     */
    data: Array<SenderFullResponse>;
};

