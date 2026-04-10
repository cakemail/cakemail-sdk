/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { DomainsResponse } from '../models/DomainsResponse';
import type { PatchDomains } from '../models/PatchDomains';
import type { PatchDomainsResponse } from '../models/PatchDomainsResponse';
import type { ValidateDomainsResponse } from '../models/ValidateDomainsResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class DomainService {
    /**
     * Show domains
     * Show the Tracking and Bounce domains.
     * @returns DomainsResponse Successful Response
     * @throws ApiError
     */
    public static showDomains({
        accountId,
    }: {
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DomainsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/brands/default/domains/default',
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
     * Change domains
     * Change the Tracking and Bounce domains.
     * @returns PatchDomainsResponse Successful Response
     * @throws ApiError
     */
    public static patchDomains({
        requestBody,
        accountId,
    }: {
        requestBody: PatchDomains,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchDomainsResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/brands/default/domains/default',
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
     * Validate domains
     * Validate and return the DNS entries for the Tracking and the Bounce domains.
     * @returns ValidateDomainsResponse Successful Response
     * @throws ApiError
     */
    public static validateDomains({
        accountId,
    }: {
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ValidateDomainsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/brands/default/domains/default/validate',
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
