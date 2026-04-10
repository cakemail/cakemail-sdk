/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPILogResponse } from './EmailAPILogResponse';
import type { FilterParameters } from './FilterParameters';
import type { HasMorePagination } from './HasMorePagination';
export type EmailAPILogsResponse = {
    /**
     * Pagination details
     */
    pagination: HasMorePagination;
    /**
     * Applied filter parameters
     */
    parameters: FilterParameters;
    /**
     * List of Email API log entries
     */
    data: Array<EmailAPILogResponse>;
};

