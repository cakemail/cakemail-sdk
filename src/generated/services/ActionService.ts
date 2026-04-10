/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Action } from '../models/Action';
import type { ActionsResponse } from '../models/ActionsResponse';
import type { CreateActionResponse } from '../models/CreateActionResponse';
import type { DeleteActionResponse } from '../models/DeleteActionResponse';
import type { GetActionResponse } from '../models/GetActionResponse';
import type { LinksResponse } from '../models/LinksResponse';
import type { PatchAction } from '../models/PatchAction';
import type { PatchActionResponse } from '../models/PatchActionResponse';
import type { SendTestAction } from '../models/SendTestAction';
import type { SendTestActionResponse } from '../models/SendTestActionResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class ActionService {
    /**
     * @deprecated
     * List actions
     * @returns ActionsResponse Successful Response
     * @throws ApiError
     */
    public static listActions({
        workflowId,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
    }: {
        workflowId: string,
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
         * - `name`
         * - `created_on`
         */
        sort?: string,
    }): CancelablePromise<ActionsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflows/{workflow_id}/actions',
            path: {
                'workflow_id': workflowId,
            },
            query: {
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
     * @deprecated
     * Create an action
     * @returns CreateActionResponse Successful Response
     * @throws ApiError
     */
    public static createAction({
        workflowId,
        requestBody,
        accountId,
        lockKey,
    }: {
        workflowId: string,
        requestBody: Action,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<CreateActionResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/workflows/{workflow_id}/actions',
            path: {
                'workflow_id': workflowId,
            },
            query: {
                'account_id': accountId,
                'lock_key': lockKey,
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
     * @deprecated
     * Get an action
     * @returns GetActionResponse Successful Response
     * @throws ApiError
     */
    public static getAction({
        workflowId,
        actionId,
        accountId,
        lockKey,
    }: {
        workflowId: string,
        actionId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<GetActionResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflows/{workflow_id}/actions/{action_id}',
            path: {
                'workflow_id': workflowId,
                'action_id': actionId,
            },
            query: {
                'account_id': accountId,
                'lock_key': lockKey,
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
     * Delete an action
     * @returns DeleteActionResponse Successful Response
     * @throws ApiError
     */
    public static deleteAction({
        actionId,
        workflowId,
        accountId,
        lockKey,
    }: {
        actionId: string,
        workflowId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<DeleteActionResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/workflows/{workflow_id}/actions/{action_id}',
            path: {
                'action_id': actionId,
                'workflow_id': workflowId,
            },
            query: {
                'account_id': accountId,
                'lock_key': lockKey,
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
     * Update an action
     * @returns PatchActionResponse Successful Response
     * @throws ApiError
     */
    public static patchAction({
        actionId,
        workflowId,
        requestBody,
        accountId,
        lockKey,
    }: {
        actionId: string,
        workflowId: string,
        requestBody: PatchAction,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<PatchActionResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/workflows/{workflow_id}/actions/{action_id}',
            path: {
                'action_id': actionId,
                'workflow_id': workflowId,
            },
            query: {
                'account_id': accountId,
                'lock_key': lockKey,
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
     * @deprecated
     * Render an action
     * @returns string Successful Response
     * @throws ApiError
     */
    public static renderAction({
        workflowId,
        actionId,
        contactId,
        accountId,
        lockKey,
    }: {
        workflowId: string,
        actionId: string,
        contactId?: number,
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<string> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflows/{workflow_id}/actions/{action_id}/render',
            path: {
                'workflow_id': workflowId,
                'action_id': actionId,
            },
            query: {
                'contact_id': contactId,
                'account_id': accountId,
                'lock_key': lockKey,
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
     * Send a test of an action
     * @returns SendTestActionResponse Successful Response
     * @throws ApiError
     */
    public static sendTestAction({
        workflowId,
        actionId,
        requestBody,
        accountId,
        lockKey,
    }: {
        workflowId: string,
        actionId: string,
        requestBody: SendTestAction,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<SendTestActionResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/workflows/{workflow_id}/actions/{action_id}/send-test',
            path: {
                'workflow_id': workflowId,
                'action_id': actionId,
            },
            query: {
                'account_id': accountId,
                'lock_key': lockKey,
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
     * @deprecated
     * Show action links
     * @returns LinksResponse Successful Response
     * @throws ApiError
     */
    public static listActionLinks({
        actionId,
        workflowId,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
    }: {
        actionId: string,
        workflowId: string,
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
    }): CancelablePromise<LinksResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflows/{workflow_id}/actions/{action_id}/links',
            path: {
                'action_id': actionId,
                'workflow_id': workflowId,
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
}
