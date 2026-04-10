/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { InterestFullResponse } from './InterestFullResponse';
import type { Pagination } from './Pagination';
export type InterestsResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of interests
     */
    data: Array<InterestFullResponse>;
};

