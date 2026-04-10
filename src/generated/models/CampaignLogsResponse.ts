/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CampaignLogResponse } from './CampaignLogResponse';
import type { PaginationWithCursor } from './PaginationWithCursor';
export type CampaignLogsResponse = {
    /**
     * Pagination details
     */
    pagination: PaginationWithCursor;
    /**
     * List of campaign log entries
     */
    data: Array<CampaignLogResponse>;
};

