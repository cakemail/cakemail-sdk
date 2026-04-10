/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CampaignLinkStatsResponse } from './CampaignLinkStatsResponse';
import type { Pagination } from './Pagination';
export type CampaignLinksStatsResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * Link click statistics
     */
    data: Array<CampaignLinkStatsResponse>;
};

