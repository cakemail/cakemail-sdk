/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountStatsResponse } from '../models/AccountStatsResponse';
import type { ActionStatsResponse } from '../models/ActionStatsResponse';
import type { CampaignLinksStatsResponse } from '../models/CampaignLinksStatsResponse';
import type { CampaignStatsResponse } from '../models/CampaignStatsResponse';
import type { CreateCampaignReportExport } from '../models/CreateCampaignReportExport';
import type { CreateCampaignsReportsExportResponse } from '../models/CreateCampaignsReportsExportResponse';
import type { DeleteCampaignsReportsExportResponse } from '../models/DeleteCampaignsReportsExportResponse';
import type { DownloadCampaignsReportsExportResponse } from '../models/DownloadCampaignsReportsExportResponse';
import type { GetCampaignsReportsExportResponse } from '../models/GetCampaignsReportsExportResponse';
import type { ListCampaignsReportsExportsResponse } from '../models/ListCampaignsReportsExportsResponse';
import type { ListStatsResponse } from '../models/ListStatsResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class ReportService {
    /**
     * Show list report
     * Get performance statistics for a list over a time period.
     * @returns ListStatsResponse Successful Response
     * @throws ApiError
     */
    public static getListStats({
        listId,
        accountId,
    }: {
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ListStatsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/lists/{list_id}',
            path: {
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show campaign report
     * Get detailed delivery and engagement statistics for a campaign.
     * @returns CampaignStatsResponse Successful Response
     * @throws ApiError
     */
    public static getCampaignStats({
        campaignId,
        accountId,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CampaignStatsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/campaigns/{campaign_id}',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show campaign links report
     * Get click statistics for each tracked link in a campaign.
     * @returns CampaignLinksStatsResponse Successful Response
     * @throws ApiError
     */
    public static getCampaignLinksStats({
        campaignId,
        startTime,
        endTime,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
    }: {
        campaignId: number,
        startTime?: number,
        endTime?: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        page?: number,
        perPage?: number,
        /**
         * Include count in the response
         */
        withCount?: boolean,
        /**
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `unique`
         * - `total`
         * - `link`
         */
        sort?: string,
    }): CancelablePromise<CampaignLinksStatsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/campaigns/{campaign_id}/links',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'start_time': startTime,
                'end_time': endTime,
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'sort': sort,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show my account report
     * Get performance statistics for your own account.
     * @returns AccountStatsResponse Successful Response
     * @throws ApiError
     */
    public static getSelfAccountStats({
        startTime,
        endTime,
    }: {
        startTime?: number,
        endTime?: number,
    }): CancelablePromise<AccountStatsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/accounts/self',
            query: {
                'start_time': startTime,
                'end_time': endTime,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show account report
     * Get performance statistics for a sub-account.
     * @returns AccountStatsResponse Successful Response
     * @throws ApiError
     */
    public static getAccountStats({
        accountId,
        startTime,
        endTime,
    }: {
        accountId: number,
        startTime?: number,
        endTime?: number,
    }): CancelablePromise<AccountStatsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/accounts/{account_id}',
            path: {
                'account_id': accountId,
            },
            query: {
                'start_time': startTime,
                'end_time': endTime,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show action report
     * @returns ActionStatsResponse Successful Response
     * @throws ApiError
     */
    public static getActionStats({
        workflowId,
        actionId,
        accountId,
    }: {
        workflowId: string,
        actionId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ActionStatsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/workflows/{workflow_id}/actions/{action_id}',
            path: {
                'workflow_id': workflowId,
                'action_id': actionId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * List campaigns reports exports
     * List all campaign report export tasks.
     * @returns ListCampaignsReportsExportsResponse Successful Response
     * @throws ApiError
     */
    public static listCampaignsReportsExports({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        filter,
    }: {
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        page?: number,
        perPage?: number,
        /**
         * Include count in the response
         */
        withCount?: boolean,
        /**
         * Valid Terms:
         * - `status`
         * - `progress`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
    }): CancelablePromise<ListCampaignsReportsExportsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/campaigns-exports',
            query: {
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'filter': filter,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Create a campaigns reports export
     * Create a new campaign report export to CSV.
     * @returns CreateCampaignsReportsExportResponse Successful Response
     * @throws ApiError
     */
    public static createCampaignsReportsExport({
        requestBody,
        accountId,
    }: {
        requestBody: CreateCampaignReportExport,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateCampaignsReportsExportResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/reports/campaigns-exports',
            query: {
                'account_id': accountId,
            },
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Get a campaigns reports export
     * Retrieve the details and status of a campaign report export task.
     * @returns GetCampaignsReportsExportResponse Successful Response
     * @throws ApiError
     */
    public static getCampaignsReportsExport({
        exportId,
        accountId,
    }: {
        exportId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<GetCampaignsReportsExportResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/campaigns-exports/{export_id}',
            path: {
                'export_id': exportId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Delete a campaigns report export
     * Delete a campaign report export.
     * @returns DeleteCampaignsReportsExportResponse Successful Response
     * @throws ApiError
     */
    public static deleteCampaignsReportsExport({
        exportId,
        accountId,
    }: {
        exportId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteCampaignsReportsExportResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/reports/campaigns-exports/{export_id}',
            path: {
                'export_id': exportId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Download a campaigns reports export
     * Get a download link for a completed campaign report export.
     * @returns DownloadCampaignsReportsExportResponse Successful Response
     * @throws ApiError
     */
    public static downloadCampaignsReportsExport({
        exportId,
        accountId,
    }: {
        exportId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DownloadCampaignsReportsExportResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/campaigns-exports/{export_id}/download',
            path: {
                'export_id': exportId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
}
