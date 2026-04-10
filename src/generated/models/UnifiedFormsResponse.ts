/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { FormFullResponse } from './FormFullResponse';
import type { Pagination } from './Pagination';
import type { SummaryEnhancedFormResponse } from './SummaryEnhancedFormResponse';
export type UnifiedFormsResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of forms
     */
    data: Array<(FormFullResponse | SummaryEnhancedFormResponse)>;
};

