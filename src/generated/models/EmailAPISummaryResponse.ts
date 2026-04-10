/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPISummaryItem } from './EmailAPISummaryItem';
import type { FilterParameters } from './FilterParameters';
import type { HasMorePagination } from './HasMorePagination';
export type EmailAPISummaryResponse = {
    /**
     * Pagination details
     */
    pagination: HasMorePagination;
    /**
     * Applied filter parameters
     */
    parameters: FilterParameters;
    /**
     * List of email summaries
     */
    data: Array<EmailAPISummaryItem>;
};

