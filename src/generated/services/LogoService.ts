/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { DeleteLogoResponse } from '../models/DeleteLogoResponse';
import type { UploadLogo } from '../models/UploadLogo';
import type { UploadLogoResponse } from '../models/UploadLogoResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class LogoService {
    /**
     * Upload a default logo
     * Upload a new account logo. The logo must be provided as a base64-encoded data URI.
     * @returns UploadLogoResponse Successful Response
     * @throws ApiError
     */
    public static uploadDefaultLogo({
        requestBody,
        accountId,
    }: {
        requestBody: UploadLogo,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UploadLogoResponse> {
        return __request(OpenAPI, {
            method: 'PUT',
            url: '/brands/default/logos/default',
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
     * Delete the default logo
     * Delete the account logo.
     * @returns DeleteLogoResponse Successful Response
     * @throws ApiError
     */
    public static deleteDefaultLogo({
        accountId,
    }: {
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteLogoResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/brands/default/logos/default',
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
