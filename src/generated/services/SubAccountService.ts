/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AccountResponse } from '../models/AccountResponse';
import type { AccountsResponse } from '../models/AccountsResponse';
import type { ConfirmAccount } from '../models/ConfirmAccount';
import type { ConfirmAccountResponse } from '../models/ConfirmAccountResponse';
import type { ConvertAccount } from '../models/ConvertAccount';
import type { CreateAccount } from '../models/CreateAccount';
import type { CreateAccountResponse } from '../models/CreateAccountResponse';
import type { DeleteAccountResponse } from '../models/DeleteAccountResponse';
import type { PatchAccount } from '../models/PatchAccount';
import type { PatchAccountResponse } from '../models/PatchAccountResponse';
import type { ResendAccountVerificationEmailResponse } from '../models/ResendAccountVerificationEmailResponse';
import type { ResendVerificationEmail } from '../models/ResendVerificationEmail';
import type { SuspendAccountResponse } from '../models/SuspendAccountResponse';
import type { UnsuspendAccountResponse } from '../models/UnsuspendAccountResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class SubAccountService {
    /**
     * Show all sub-accounts
     * @returns AccountsResponse Successful Response
     * @throws ApiError
     */
    public static listAccounts({
        partnerAccountId,
        recursive = false,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
        filter,
    }: {
        partnerAccountId?: number,
        recursive?: boolean,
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
         * - `created_on`
         */
        sort?: string,
        /**
         * Valid Terms:
         * - `name`
         * - `status`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
    }): CancelablePromise<AccountsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/accounts',
            query: {
                'partner_account_id': partnerAccountId,
                'recursive': recursive,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'sort': sort,
                'filter': filter,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Create a sub-account
     * @returns CreateAccountResponse Successful Response
     * @throws ApiError
     */
    public static createAccount({
        requestBody,
        partnerAccountId,
        skipVerification = false,
    }: {
        requestBody: CreateAccount,
        partnerAccountId?: number,
        skipVerification?: boolean,
    }): CancelablePromise<CreateAccountResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/accounts',
            query: {
                'partner_account_id': partnerAccountId,
                'skip_verification': skipVerification,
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
     * Show sub-account details
     * @returns AccountResponse Successful Response
     * @throws ApiError
     */
    public static getAccount({
        accountId,
    }: {
        accountId: string,
    }): CancelablePromise<AccountResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/accounts/{account_id}',
            path: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Delete a sub-account
     * @returns DeleteAccountResponse Successful Response
     * @throws ApiError
     */
    public static deleteAccount({
        accountId,
    }: {
        accountId: string,
    }): CancelablePromise<DeleteAccountResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/accounts/{account_id}',
            path: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Update a sub-account
     * @returns PatchAccountResponse Successful Response
     * @throws ApiError
     */
    public static patchAccount({
        accountId,
        requestBody,
    }: {
        accountId: number,
        requestBody: PatchAccount,
    }): CancelablePromise<PatchAccountResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/accounts/{account_id}',
            path: {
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
     * Suspend a sub-account
     * @returns SuspendAccountResponse Successful Response
     * @throws ApiError
     */
    public static suspendAccount({
        accountId,
    }: {
        accountId: number,
    }): CancelablePromise<SuspendAccountResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/accounts/{account_id}/suspend',
            path: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Unsuspend a sub-account
     * @returns UnsuspendAccountResponse Successful Response
     * @throws ApiError
     */
    public static unsuspendAccount({
        accountId,
    }: {
        accountId: number,
    }): CancelablePromise<UnsuspendAccountResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/accounts/{account_id}/unsuspend',
            path: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Confirm sub-account creation
     * @returns ConfirmAccountResponse Successful Response
     * @throws ApiError
     */
    public static confirmAccount({
        accountId,
        requestBody,
    }: {
        accountId: string,
        requestBody: ConfirmAccount,
    }): CancelablePromise<ConfirmAccountResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/accounts/{account_id}/confirm',
            path: {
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
     * Resend the account verification email
     * @returns ResendAccountVerificationEmailResponse Successful Response
     * @throws ApiError
     */
    public static resendAccountVerification({
        requestBody,
    }: {
        requestBody: ResendVerificationEmail,
    }): CancelablePromise<ResendAccountVerificationEmailResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/accounts/resend-verification-email',
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Convert an account to an Organization
     * @returns AccountResponse Successful Response
     * @throws ApiError
     */
    public static convertAccountToOrganization({
        accountId,
        requestBody,
    }: {
        accountId: number,
        requestBody?: ConvertAccount,
    }): CancelablePromise<AccountResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/accounts/{account_id}/convert-to-organization',
            path: {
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
