/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Pagination } from './Pagination';
import type { TagFullResponse } from './TagFullResponse';
export type TagsResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of tags
     */
    data: Array<TagFullResponse>;
};

