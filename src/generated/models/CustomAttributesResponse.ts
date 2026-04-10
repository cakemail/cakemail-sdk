/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CustomAttributeFullResponse } from './CustomAttributeFullResponse';
import type { Pagination } from './Pagination';
export type CustomAttributesResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of custom attributes
     */
    data: Array<CustomAttributeFullResponse>;
};

