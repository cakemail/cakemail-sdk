/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailLogResponse } from './EmailLogResponse';
import type { Pagination } from './Pagination';
export type EmailLogsResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of email log entries
     */
    data: Array<EmailLogResponse>;
};

