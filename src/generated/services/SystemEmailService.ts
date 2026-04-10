/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { PutSystemEmailsResponse } from '../models/PutSystemEmailsResponse';
import type { SystemEmailsResponse } from '../models/SystemEmailsResponse';
import type { SystemEmailsTemplates } from '../models/SystemEmailsTemplates';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class SystemEmailService {
    /**
     * Show system emails configuration
     * Show system emails configuration
     * @returns SystemEmailsResponse Successful Response
     * @throws ApiError
     */
    public static showSystemEmails({
        accountId,
    }: {
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SystemEmailsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/brands/default/system-emails',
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
     * Set system emails configuration
     * Set system emails configuration
     * @returns PutSystemEmailsResponse Successful Response
     * @throws ApiError
     */
    public static setSystemEmails({
        requestBody,
        accountId,
    }: {
        requestBody: SystemEmailsTemplates,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PutSystemEmailsResponse> {
        return __request(OpenAPI, {
            method: 'PUT',
            url: '/brands/default/system-emails',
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
     * Update system emails configuration
     * Partially update system emails configuration
     * @returns PutSystemEmailsResponse Successful Response
     * @throws ApiError
     */
    public static patchSystemEmails({
        requestBody,
        accountId,
    }: {
        requestBody: SystemEmailsTemplates,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PutSystemEmailsResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/brands/default/system-emails',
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
