/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CampaignBlueprintResponse } from '../models/CampaignBlueprintResponse';
import type { CampaignBlueprintsResponse } from '../models/CampaignBlueprintsResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class CampaignBlueprintService {
    /**
     * Show all campaign blueprints
     * List all available campaign blueprints. Blueprints are pre-built
     * campaign designs that can be used as starting points.
     * @returns CampaignBlueprintsResponse Successful Response
     * @throws ApiError
     */
    public static listCampaignBlueprints({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        filter,
        sort = 'id',
    }: {
        accountId?: number,
        page?: number,
        perPage?: number,
        /**
         * Include count in the response
         */
        withCount?: boolean,
        /**
         * Valid Terms:
         * - `tag`
         * - `not_tag`
         * - `name`
         * - `is_owner`
         * - `is_not_owner`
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
         * - `id`
         * - `created_on`
         * - `updated_on`
         * - `name`
         */
        sort?: string,
    }): CancelablePromise<CampaignBlueprintsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/campaign-blueprints',
            query: {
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
     * Get a campaign blueprint
     * Retrieve the full details of a campaign blueprint, including its
     * content and metadata.
     * @returns CampaignBlueprintResponse Successful Response
     * @throws ApiError
     */
    public static getCampaignBlueprint({
        blueprintId,
        accountId,
    }: {
        blueprintId: number,
        accountId?: number,
    }): CancelablePromise<CampaignBlueprintResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/campaign-blueprints/{blueprint_id}',
            path: {
                'blueprint_id': blueprintId,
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
     * Render campaign blueprint
     * Render a campaign blueprint's HTML content for preview.
     * @returns string Successful Response
     * @throws ApiError
     */
    public static renderCampaignBlueprint({
        blueprintId,
    }: {
        blueprintId: number,
    }): CancelablePromise<string> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/campaign-blueprints/{blueprint_id}/render',
            path: {
                'blueprint_id': blueprintId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
}
