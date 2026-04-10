/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ActionLogsResponse } from '../models/ActionLogsResponse';
import type { CampaignLogExportsResponse } from '../models/CampaignLogExportsResponse';
import type { CampaignLogsResponse } from '../models/CampaignLogsResponse';
import type { CreateCampaignLogExportRequest } from '../models/CreateCampaignLogExportRequest';
import type { CreateCampaignLogExportResponse } from '../models/CreateCampaignLogExportResponse';
import type { CreateListLogsExportRequest } from '../models/CreateListLogsExportRequest';
import type { CreateListLogsExportResponse } from '../models/CreateListLogsExportResponse';
import type { DownloadCampaignLogExportResponse } from '../models/DownloadCampaignLogExportResponse';
import type { DownloadListLogsExportResponse } from '../models/DownloadListLogsExportResponse';
import type { ListLogsExportsResponse } from '../models/ListLogsExportsResponse';
import type { ListLogsResponse } from '../models/ListLogsResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class LogService {
    /**
     * Show list logs
     * Get activity logs for a list, including subscription and unsubscription events.
     * @returns ListLogsResponse Successful Response
     * @throws ApiError
     */
    public static getListLogs({
        listId,
        startTime,
        endTime,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        filter,
    }: {
        listId: number,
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
         * Valid Terms:
         * - `additional_info`
         * - `contact_id`
         * - `email`
         * - `uniques`
         * - `group_by_contact`
         * - `track_id`
         * - `log_id`
         * - `start_id`
         * - `end_id`
         * - `totals`
         * - `type`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
    }): CancelablePromise<ListLogsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/logs/lists/{list_id}',
            path: {
                'list_id': listId,
            },
            query: {
                'start_time': startTime,
                'end_time': endTime,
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
     * Show campaign logs
     * Get activity logs for a campaign, including sends, opens, clicks, and bounces.
     * @returns CampaignLogsResponse Successful Response
     * @throws ApiError
     */
    public static getCampaignLogs({
        campaignId,
        startTime,
        endTime,
        cursor,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        filter,
        sort,
    }: {
        campaignId: number,
        startTime?: number,
        endTime?: number,
        cursor?: string,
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
         * - `additional_info`
         * - `link_id`
         * - `contact_id`
         * - `email`
         * - `uniques`
         * - `group_by_contact`
         * - `log_id`
         * - `totals`
         * - `type`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
        /**
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `time`
         * - `log_id`
         */
        sort?: string,
    }): CancelablePromise<CampaignLogsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/logs/campaigns/{campaign_id}',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'start_time': startTime,
                'end_time': endTime,
                'cursor': cursor,
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'filter': filter,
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
     * Show action logs
     * @returns ActionLogsResponse Successful Response
     * @throws ApiError
     */
    public static getActionLogs({
        workflowId,
        actionId,
        startTime,
        endTime,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        filter,
        sort,
    }: {
        workflowId: string,
        actionId: string,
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
         * Valid Terms:
         * - `additional_info`
         * - `link_id`
         * - `contact_id`
         * - `email`
         * - `log_id`
         * - `track_id`
         * - `type`
         * - `group_by_contact`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
        /**
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `time`
         * - `log_id`
         */
        sort?: string,
    }): CancelablePromise<ActionLogsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/logs/workflows/{workflow_id}/actions/{action_id}',
            path: {
                'workflow_id': workflowId,
                'action_id': actionId,
            },
            query: {
                'start_time': startTime,
                'end_time': endTime,
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'filter': filter,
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
     * Show all campaign log exports
     * Show all campaign log exports
     * @returns CampaignLogExportsResponse Successful Response
     * @throws ApiError
     */
    public static listCampaignLogExports({
        campaignId,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
    }: {
        campaignId: number,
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
    }): CancelablePromise<CampaignLogExportsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/logs/campaigns/{campaign_id}/exports',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Create a campaign log export
     * Export to CSV a campaign log.
     * @returns CreateCampaignLogExportResponse Successful Response
     * @throws ApiError
     */
    public static campaignLogExportCreate({
        campaignId,
        description,
        accountId,
        filter,
        requestBody,
    }: {
        campaignId: number,
        /**
         * @deprecated
         */
        description?: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Valid Terms:
         * - `additional_info`
         * - `link_id`
         * - `contact_id`
         * - `email`
         * - `uniques`
         * - `group_by_contact`
         * - `log_id`
         * - `totals`
         * - `type`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         * @deprecated
         */
        filter?: string,
        requestBody?: CreateCampaignLogExportRequest,
    }): CancelablePromise<CreateCampaignLogExportResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/logs/campaigns/{campaign_id}/exports',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'description': description,
                'account_id': accountId,
                'filter': filter,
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
     * Download a campaign log export
     * Returns the URL to download the exported CSV file.
     * @returns DownloadCampaignLogExportResponse Successful Response
     * @throws ApiError
     */
    public static campaignLogExportDownload({
        campaignLogExportId,
        campaignId,
        accountId,
    }: {
        campaignLogExportId: string,
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DownloadCampaignLogExportResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/logs/campaigns/{campaign_id}/exports/{campaign_log_export_id}/download',
            path: {
                'campaign_log_export_id': campaignLogExportId,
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
     * Show all list logs exports
     * Show all list logs exports
     * @returns ListLogsExportsResponse Successful Response
     * @throws ApiError
     */
    public static listListLogsExports({
        listId,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
    }: {
        listId: number,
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
    }): CancelablePromise<ListLogsExportsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/logs/lists/{list_id}/exports',
            path: {
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Create a list log export
     * Export List Activity Logs to CSV.
     * @returns CreateListLogsExportResponse Successful Response
     * @throws ApiError
     */
    public static listLogsExportCreate({
        listId,
        accountId,
        requestBody,
    }: {
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        requestBody?: CreateListLogsExportRequest,
    }): CancelablePromise<CreateListLogsExportResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/logs/lists/{list_id}/exports',
            path: {
                'list_id': listId,
            },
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
     * Download a list logs export
     * Returns the URL to download the exported CSV file.
     * @returns DownloadListLogsExportResponse Successful Response
     * @throws ApiError
     */
    public static listLogsExportDownload({
        listLogsExportId,
        listId,
        accountId,
    }: {
        listLogsExportId: string,
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DownloadListLogsExportResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/logs/lists/{list_id}/exports/{list_logs_export_id}/download',
            path: {
                'list_logs_export_id': listLogsExportId,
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
}
