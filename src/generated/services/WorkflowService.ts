/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ActivateWorkflowResponse } from '../models/ActivateWorkflowResponse';
import type { CreateWorkflowResponse } from '../models/CreateWorkflowResponse';
import type { DeactivateWorkflowResponse } from '../models/DeactivateWorkflowResponse';
import type { DeleteWorkflowResponse } from '../models/DeleteWorkflowResponse';
import type { GetWorkflowResponse } from '../models/GetWorkflowResponse';
import type { ListWorkflowsResponse } from '../models/ListWorkflowsResponse';
import type { LockWorkflow } from '../models/LockWorkflow';
import type { LockWorkflowResponse } from '../models/LockWorkflowResponse';
import type { PatchWorkflow } from '../models/PatchWorkflow';
import type { PatchWorkflowResponse } from '../models/PatchWorkflowResponse';
import type { UnlockWorkflow } from '../models/UnlockWorkflow';
import type { UnlockWorkflowResponse } from '../models/UnlockWorkflowResponse';
import type { Workflow } from '../models/Workflow';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class WorkflowService {
    /**
     * @deprecated
     * Show all workflows
     * @returns ListWorkflowsResponse Successful Response
     * @throws ApiError
     */
    public static listWorkflows({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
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
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `name`
         * - `description`
         * - `goal`
         * - `status`
         * - `created_on`
         * - `updated_on`
         * - `activated_on`
         */
        sort?: string,
    }): CancelablePromise<ListWorkflowsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflows',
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
     * Create a workflow
     * @returns CreateWorkflowResponse Successful Response
     * @throws ApiError
     */
    public static createWorkflow({
        requestBody,
        accountId,
        lockKey,
    }: {
        requestBody: Workflow,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<CreateWorkflowResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/workflows',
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
     * Show a workflow
     * @returns GetWorkflowResponse Successful Response
     * @throws ApiError
     */
    public static getWorkflow({
        workflowId,
        accountId,
        lockKey,
    }: {
        workflowId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<GetWorkflowResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/workflows/{workflow_id}',
            path: {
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
     * Delete a workflow
     * @returns DeleteWorkflowResponse Successful Response
     * @throws ApiError
     */
    public static deleteWorkflow({
        workflowId,
        accountId,
        lockKey,
    }: {
        workflowId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<DeleteWorkflowResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/workflows/{workflow_id}',
            path: {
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
     * Update a workflow
     * @returns PatchWorkflowResponse Successful Response
     * @throws ApiError
     */
    public static patchWorkflow({
        workflowId,
        requestBody,
        accountId,
        lockKey,
    }: {
        workflowId: string,
        requestBody: PatchWorkflow,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<PatchWorkflowResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/workflows/{workflow_id}',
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
     * Activate a workflow
     * @returns ActivateWorkflowResponse Successful Response
     * @throws ApiError
     */
    public static activateWorkflow({
        workflowId,
        accountId,
        lockKey,
        senderEmail,
    }: {
        workflowId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
        senderEmail?: string,
    }): CancelablePromise<ActivateWorkflowResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/workflows/{workflow_id}/activate',
            path: {
                'workflow_id': workflowId,
            },
            query: {
                'account_id': accountId,
                'lock_key': lockKey,
                'sender_email': senderEmail,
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
     * Deactivate a workflow
     * @returns DeactivateWorkflowResponse Successful Response
     * @throws ApiError
     */
    public static deactivateWorkflow({
        workflowId,
        accountId,
        lockKey,
    }: {
        workflowId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Locking key, preventing other users from modifying this workflow for a short period.
         */
        lockKey?: string,
    }): CancelablePromise<DeactivateWorkflowResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/workflows/{workflow_id}/deactivate',
            path: {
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
     * Lock a workflow
     * @returns LockWorkflowResponse Successful Response
     * @throws ApiError
     */
    public static lockWorkflow({
        workflowId,
        requestBody,
        accountId,
    }: {
        workflowId: string,
        requestBody: LockWorkflow,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<LockWorkflowResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/workflows/{workflow_id}/lock',
            path: {
                'workflow_id': workflowId,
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
     * @deprecated
     * Unlock a workflow
     * @returns UnlockWorkflowResponse Successful Response
     * @throws ApiError
     */
    public static unlockWorkflow({
        workflowId,
        requestBody,
        accountId,
    }: {
        workflowId: string,
        requestBody: UnlockWorkflow,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UnlockWorkflowResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/workflows/{workflow_id}/unlock',
            path: {
                'workflow_id': workflowId,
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
}
