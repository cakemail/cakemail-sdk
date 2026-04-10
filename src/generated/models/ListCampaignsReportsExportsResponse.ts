/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CampaignsReportsExportResponse } from './CampaignsReportsExportResponse';
import type { Pagination } from './Pagination';
export type ListCampaignsReportsExportsResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of campaign report exports
     */
    data: Array<CampaignsReportsExportResponse>;
};

