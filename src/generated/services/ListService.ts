/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AcceptListPolicyResponse } from '../models/AcceptListPolicyResponse';
import type { ArchiveListResponse } from '../models/ArchiveListResponse';
import type { CreateListResponse } from '../models/CreateListResponse';
import type { CreateSubscriptionFormEndpointRequest } from '../models/CreateSubscriptionFormEndpointRequest';
import type { CreateSubscriptionFormEndpointResponse } from '../models/CreateSubscriptionFormEndpointResponse';
import type { DeleteListResponse } from '../models/DeleteListResponse';
import type { DeleteSubscriptionFormEndpointResponse } from '../models/DeleteSubscriptionFormEndpointResponse';
import type { DisableSubscriptionFormEndpointResponse } from '../models/DisableSubscriptionFormEndpointResponse';
import type { EnableSubscriptionFormEndpointResponse } from '../models/EnableSubscriptionFormEndpointResponse';
import type { List } from '../models/List';
import type { ListResponse } from '../models/ListResponse';
import type { ListsResponse } from '../models/ListsResponse';
import type { ListSubscriptionFormEndpointResponse } from '../models/ListSubscriptionFormEndpointResponse';
import type { PatchListResponse } from '../models/PatchListResponse';
import type { PatchSubscriptionFormEndpointRequest } from '../models/PatchSubscriptionFormEndpointRequest';
import type { PatchSubscriptionFormEndpointResponse } from '../models/PatchSubscriptionFormEndpointResponse';
import type { ShowSubscriptionFormEndpointResponse } from '../models/ShowSubscriptionFormEndpointResponse';
import type { UpdateList } from '../models/UpdateList';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class ListService {
    /**
     * Show all lists
     * @returns ListsResponse Successful Response
     * @throws ApiError
     */
    public static listLists({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        filter,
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
         * Valid Terms:
         * - `status`
         * - `name`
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
         * - `name`
         * - `created_on`
         */
        sort?: string,
    }): CancelablePromise<ListsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists',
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
            },
        });
    }
    /**
     * Create a List
     * @returns CreateListResponse Successful Response
     * @throws ApiError
     */
    public static createList({
        requestBody,
        accountId,
    }: {
        requestBody: List,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateListResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists',
            query: {
                'account_id': accountId,
            },
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Show a list parameters
     * @returns ListResponse Successful Response
     * @throws ApiError
     */
    public static getList({
        listId,
        accountId,
    }: {
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ListResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}',
            path: {
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Delete a List
     * @returns DeleteListResponse Successful Response
     * @throws ApiError
     */
    public static deleteList({
        listId,
        accountId,
    }: {
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteListResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/lists/{list_id}',
            path: {
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Update a list parameters
     * @returns PatchListResponse Successful Response
     * @throws ApiError
     */
    public static patchList({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: UpdateList,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchListResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/lists/{list_id}',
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
            },
        });
    }
    /**
     * Accept policy for a list
     * @returns AcceptListPolicyResponse Successful Response
     * @throws ApiError
     */
    public static acceptListPolicy({
        listId,
        accountId,
    }: {
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<AcceptListPolicyResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/accept-policy',
            path: {
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Archive a list
     * @returns ArchiveListResponse Successful Response
     * @throws ApiError
     */
    public static archiveList({
        listId,
        accountId,
    }: {
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ArchiveListResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/archive',
            path: {
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * @deprecated
     * Enable a subscription form endpoint
     * @returns EnableSubscriptionFormEndpointResponse Successful Response
     * @throws ApiError
     */
    public static enableSubscriptionFormEndpoint({
        formId,
        listId,
        accountId,
    }: {
        formId: string,
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<EnableSubscriptionFormEndpointResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/forms/{form_id}/enable',
            path: {
                'form_id': formId,
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * @deprecated
     * Disable a subscription form endpoint
     * @returns DisableSubscriptionFormEndpointResponse Successful Response
     * @throws ApiError
     */
    public static disableSubscriptionFormEndpoint({
        formId,
        listId,
        accountId,
    }: {
        formId: string,
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DisableSubscriptionFormEndpointResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/forms/{form_id}/disable',
            path: {
                'form_id': formId,
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * @deprecated
     * List subscription form endpoints
     * @returns ListSubscriptionFormEndpointResponse Successful Response
     * @throws ApiError
     */
    public static listSubscriptionFormEndpoints({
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
    }): CancelablePromise<ListSubscriptionFormEndpointResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/forms',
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
            },
        });
    }
    /**
     * @deprecated
     * Create a subscription form endpoint
     * @returns CreateSubscriptionFormEndpointResponse Successful Response
     * @throws ApiError
     */
    public static createSubscriptionFormEndpoint({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: CreateSubscriptionFormEndpointRequest,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateSubscriptionFormEndpointResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/forms',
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
            },
        });
    }
    /**
     * @deprecated
     * Show a subscription form endpoint
     * @returns ShowSubscriptionFormEndpointResponse Successful Response
     * @throws ApiError
     */
    public static showSubscriptionFormEndpoint({
        formId,
        listId,
        accountId,
    }: {
        formId: string,
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ShowSubscriptionFormEndpointResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/forms/{form_id}',
            path: {
                'form_id': formId,
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * @deprecated
     * Delete a subscription form endpoint
     * @returns DeleteSubscriptionFormEndpointResponse Successful Response
     * @throws ApiError
     */
    public static deleteSubscriptionFormEndpoint({
        formId,
        listId,
        accountId,
    }: {
        formId: string,
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteSubscriptionFormEndpointResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/lists/{list_id}/forms/{form_id}',
            path: {
                'form_id': formId,
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * @deprecated
     * Patch a subscription form endpoint
     * @returns PatchSubscriptionFormEndpointResponse Successful Response
     * @throws ApiError
     */
    public static patchSubscriptionFormEndpoint({
        formId,
        listId,
        requestBody,
        accountId,
    }: {
        formId: string,
        listId: number,
        requestBody: PatchSubscriptionFormEndpointRequest,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchSubscriptionFormEndpointResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/lists/{list_id}/forms/{form_id}',
            path: {
                'form_id': formId,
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
            },
        });
    }
}
