/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CreateAttributeResponse } from '../models/CreateAttributeResponse';
import type { CreateCustomAttribute } from '../models/CreateCustomAttribute';
import type { CustomAttributeResponse } from '../models/CustomAttributeResponse';
import type { CustomAttributesResponse } from '../models/CustomAttributesResponse';
import type { DeleteCustomAttributeResponse } from '../models/DeleteCustomAttributeResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class CustomAttributeService {
    /**
     * Show all custom attributes
     * List all custom attributes defined for the account.
     * @returns CustomAttributesResponse Successful Response
     * @throws ApiError
     */
    public static listCustomAttributes({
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
    }): CancelablePromise<CustomAttributesResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/custom-attributes',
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
     * Create a custom attribute
     * Define a new custom attribute for contacts.
     * @returns CreateAttributeResponse Successful Response
     * @throws ApiError
     */
    public static createCustomAttribute({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: CreateCustomAttribute,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateAttributeResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/custom-attributes',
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
     * Show a custom attribute
     * Retrieve the details of a custom attribute.
     * @returns CustomAttributeResponse Successful Response
     * @throws ApiError
     */
    public static getCustomAttribute({
        listId,
        name,
        accountId,
    }: {
        listId: number,
        name: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CustomAttributeResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/custom-attributes/{name}',
            path: {
                'list_id': listId,
                'name': name,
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
     * Delete a custom attribute
     * Delete a custom attribute definition. Existing values on contacts are removed.
     * @returns DeleteCustomAttributeResponse Successful Response
     * @throws ApiError
     */
    public static deleteCustomAttribute({
        listId,
        name,
        accountId,
    }: {
        listId: number,
        /**
         * Cannot be one of the reserved terms: id, email, status, registered, bounce_type, bounce_count, tags, _tags
         */
        name: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteCustomAttributeResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/lists/{list_id}/custom-attributes/{name}',
            path: {
                'list_id': listId,
                'name': name,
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
