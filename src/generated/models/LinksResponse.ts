/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { LinkFullResponse } from './LinkFullResponse';
import type { Pagination } from './Pagination';
export type LinksResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of links
     */
    data: Array<LinkFullResponse>;
};

