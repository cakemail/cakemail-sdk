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
     * Retrieve the full details of the authenticated user's account, including
     * name, address, contact information, usage limits, feature flags, and domain
     * configuration.
     * @returns AccountResponse Successful Response
     * @throws ApiError
     */
    public static getSelfAccount(): CancelablePromise<AccountResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/accounts/self',
            errors: {
                400: `Bad Request`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Update my account
     * Update the authenticated user's account. All fields are optional — only
     * provided fields are updated. The address is validated against a geocoding
     * service; if the provided address differs from the geocoded result, warnings
     * with suggested corrections are included in the response.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Convert my account to an Organization
     * Convert the authenticated user's account into an organization. An
     * organization account can create and manage sub-accounts, each with
     * their own users, contacts, and campaigns. This operation is irreversible.
     * @returns AccountResponse Successful Response
     * @throws ApiError
     */
    public static convertSelfAccountToOrganization(): CancelablePromise<AccountResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/accounts/self/convert-to-organization',
            errors: {
                400: `Bad Request`,
                500: `Internal Server Error`,
            },
        });
    }
}
