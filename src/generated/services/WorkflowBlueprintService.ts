/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ActionsResponse } from '../models/ActionsResponse';
import type { WorkflowBlueprintActionResponse } from '../models/WorkflowBlueprintActionResponse';
import type { WorkflowBlueprintResponse } from '../models/WorkflowBlueprintResponse';
import type { WorkflowBlueprintsResponse } from '../models/WorkflowBlueprintsResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class WorkflowBlueprintService {
    /**
     * @deprecated
     * Show all workflow blueprints
     * @returns WorkflowBlueprintsResponse Successful Response
     * @throws ApiError
     */
    public static listWorkflowBlueprints({
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
    }: {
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
         * - `name`
         * - `description`
         * - `goal`
         * - `created_on`
         * - `updated_on`
         */
        sort?: string,
    }): CancelablePromise<WorkflowBlueprintsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflow-blueprints',
            query: {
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
     * @deprecated
     * Show a workflow blueprint
     * @returns WorkflowBlueprintResponse Successful Response
     * @throws ApiError
     */
    public static getWorkflowBlueprint({
        blueprintId,
    }: {
        blueprintId: string,
    }): CancelablePromise<WorkflowBlueprintResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflow-blueprints/{blueprint_id}',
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
    /**
     * @deprecated
     * Show workflow blueprint actions
     * @returns ActionsResponse Successful Response
     * @throws ApiError
     */
    public static listWorkflowBlueprintActions({
        blueprintId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
    }: {
        blueprintId: string,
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
         * - `name`
         * - `created_on`
         */
        sort?: string,
    }): CancelablePromise<ActionsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflow-blueprints/{blueprint_id}/actions',
            path: {
                'blueprint_id': blueprintId,
            },
            query: {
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
     * @deprecated
     * Show a workflow blueprint action
     * @returns WorkflowBlueprintActionResponse Successful Response
     * @throws ApiError
     */
    public static getWorkflowBlueprintAction({
        blueprintId,
        actionId,
    }: {
        blueprintId: string,
        actionId: string,
    }): CancelablePromise<WorkflowBlueprintActionResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflow-blueprints/{blueprint_id}/actions/{action_id}',
            path: {
                'blueprint_id': blueprintId,
                'action_id': actionId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
}
