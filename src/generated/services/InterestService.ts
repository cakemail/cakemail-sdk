/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { InterestCreate } from '../models/InterestCreate';
import type { InterestCreatedResponse } from '../models/InterestCreatedResponse';
import type { InterestDeletedResponse } from '../models/InterestDeletedResponse';
import type { InterestPatch } from '../models/InterestPatch';
import type { InterestPatchedResponse } from '../models/InterestPatchedResponse';
import type { InterestResponse } from '../models/InterestResponse';
import type { InterestsResponse } from '../models/InterestsResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class InterestService {
    /**
     * Show all Interests
     * List all interests defined for the account.
     * @returns InterestsResponse Successful Response
     * @throws ApiError
     */
    public static listInterests({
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
    }): CancelablePromise<InterestsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/interests',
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
     * Create an Interest
     * Create a new interest category.
     * @returns InterestCreatedResponse Successful Response
     * @throws ApiError
     */
    public static createInterest({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: InterestCreate,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<InterestCreatedResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/interests',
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
     * Get an Interest
     * Retrieve the details of an interest.
     * @returns InterestResponse Successful Response
     * @throws ApiError
     */
    public static getInterest({
        listId,
        interestName,
        accountId,
    }: {
        listId: number,
        interestName: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<InterestResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/interests/{interest_name}',
            path: {
                'list_id': listId,
                'interest_name': interestName,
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
     * Delete an Interest
     * Delete an interest. Contacts that had this interest will have it removed.
     * @returns InterestDeletedResponse Successful Response
     * @throws ApiError
     */
    public static deleteInterest({
        listId,
        interestName,
        accountId,
    }: {
        listId: number,
        interestName: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<InterestDeletedResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/lists/{list_id}/interests/{interest_name}',
            path: {
                'list_id': listId,
                'interest_name': interestName,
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
     * Update an Interest
     * Update an interest's name.
     * @returns InterestPatchedResponse Successful Response
     * @throws ApiError
     */
    public static patchInterest({
        listId,
        interestName,
        requestBody,
        accountId,
    }: {
        listId: number,
        interestName: string,
        requestBody: InterestPatch,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<InterestPatchedResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/lists/{list_id}/interests/{interest_name}',
            path: {
                'list_id': listId,
                'interest_name': interestName,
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
