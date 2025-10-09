/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountResponse } from '../models/AccountResponse';
import type { PatchAccountResponse } from '../models/PatchAccountResponse';
import type { PatchSelfAccount } from '../models/PatchSelfAccount';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class AccountService {
    /**
     * Show my account details
     * @returns AccountResponse Successful Response
     * @throws ApiError
     */
    public static getSelfAccount(): CancelablePromise<AccountResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/accounts/self',
            errors: {
                400: `Bad Request`,
            },
        });
    }
    /**
     * Update my account
     * @returns PatchAccountResponse Successful Response
     * @throws ApiError
     */
    public static patchSelfAccount({
        requestBody,
    }: {
        requestBody: PatchSelfAccount,
    }): CancelablePromise<PatchAccountResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/accounts/self',
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Convert my account to an Organization
     * @returns AccountResponse Successful Response
     * @throws ApiError
     */
    public static convertSelfAccountToOrganization(): CancelablePromise<AccountResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/accounts/self/convert-to-organization',
            errors: {
                400: `Bad Request`,
            },
        });
    }
}
