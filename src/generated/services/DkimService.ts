/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CreateDkim } from '../models/CreateDkim';
import type { CreateDkimResponse } from '../models/CreateDkimResponse';
import type { DeleteDkimKeyResponse } from '../models/DeleteDkimKeyResponse';
import type { DkimKeyResponse } from '../models/DkimKeyResponse';
import type { DkimKeysResponse } from '../models/DkimKeysResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class DkimService {
    /**
     * List Dkim Keys
     * List all DKIM keys configured for the account.
     * @returns DkimKeysResponse Successful Response
     * @throws ApiError
     */
    public static listDkimKeysBrandsDefaultDkimGet({
        accountId,
    }: {
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DkimKeysResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/brands/default/dkim',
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
     * Create Dkim Key
     * Create a new DKIM key for a domain. Returns the DNS records
     * that must be added to your domain's DNS configuration.
     * @returns CreateDkimResponse Successful Response
     * @throws ApiError
     */
    public static createDkimKeyBrandsDefaultDkimPost({
        requestBody,
        accountId,
    }: {
        requestBody: CreateDkim,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateDkimResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/brands/default/dkim',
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
     * Get Dkim Key
     * Retrieve a DKIM key's details, including the DNS records
     * that need to be configured.
     * @returns DkimKeyResponse Successful Response
     * @throws ApiError
     */
    public static getDkimKeyBrandsDefaultDkimIdGet({
        id,
        accountId,
    }: {
        id: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DkimKeyResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/brands/default/dkim/{id}',
            path: {
                'id': id,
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
     * Delete Dkim Key
     * Delete a DKIM key.
     * @returns DeleteDkimKeyResponse Successful Response
     * @throws ApiError
     */
    public static deleteDkimKeyBrandsDefaultDkimIdDelete({
        id,
        accountId,
    }: {
        id: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteDkimKeyResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/brands/default/dkim/{id}',
            path: {
                'id': id,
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
