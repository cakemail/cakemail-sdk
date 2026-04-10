/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CampaignLogExportFullResponse } from './CampaignLogExportFullResponse';
import type { Pagination } from './Pagination';
export type CampaignLogExportsResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of campaign log exports
     */
    data: Array<CampaignLogExportFullResponse>;
};

