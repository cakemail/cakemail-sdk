/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Pagination } from './Pagination';
import type { TemplateSummaryResponse } from './TemplateSummaryResponse';
export type TemplatesResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of templates
     */
    data: Array<TemplateSummaryResponse>;
};

