/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ActivateMFARequest } from '../models/ActivateMFARequest';
import type { ActivateMFAResponse } from '../models/ActivateMFAResponse';
import type { ConfirmUserResponse } from '../models/ConfirmUserResponse';
import type { CreateMFARequest } from '../models/CreateMFARequest';
import type { CreateMFAResponse } from '../models/CreateMFAResponse';
import type { CreateUserResponse } from '../models/CreateUserResponse';
import type { DeleteMFAResponse } from '../models/DeleteMFAResponse';
import type { DeleteUserResponse } from '../models/DeleteUserResponse';
import type { ForgotMyPassword } from '../models/ForgotMyPassword';
import type { GetMFAPortalResponse } from '../models/GetMFAPortalResponse';
import type { Languages } from '../models/Languages';
import type { ListMFAResponse } from '../models/ListMFAResponse';
import type { PatchUser } from '../models/PatchUser';
import type { PatchUserResponse } from '../models/PatchUserResponse';
import type { RecoveryCodesResponse } from '../models/RecoveryCodesResponse';
import type { ResendUserVerificationEmailResponse } from '../models/ResendUserVerificationEmailResponse';
import type { ResetPasswordConfirm } from '../models/ResetPasswordConfirm';
import type { ResetPasswordConfirmResponse } from '../models/ResetPasswordConfirmResponse';
import type { ResetPasswordResponse } from '../models/ResetPasswordResponse';
import type { ResetUserPassword } from '../models/ResetUserPassword';
import type { SuspendUserResponse } from '../models/SuspendUserResponse';
import type { User } from '../models/User';
import type { UserConfirmation } from '../models/UserConfirmation';
import type { UserResponse } from '../models/UserResponse';
import type { UsersResponse } from '../models/UsersResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class UserService {
    /**
     * Show my user details
     * @returns UserResponse Successful Response
     * @throws ApiError
     */
    public static getSelfUser(): CancelablePromise<UserResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/users/self',
            errors: {
                400: `Bad Request`,
            },
        });
    }
    /**
     * Forgot my password
     * Sends an email containing a reset password token.
     * @returns ResetPasswordResponse Successful Response
     * @throws ApiError
     */
    public static forgotMyPassword({
        requestBody,
        accountId,
        language,
    }: {
        requestBody: ForgotMyPassword,
        accountId?: number,
        language?: Languages,
    }): CancelablePromise<ResetPasswordResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/forgot-my-password',
            query: {
                'account_id': accountId,
                'language': language,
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
     * Reset my password
     * Sends an email containing a reset password token.
     * @returns ResetPasswordResponse Successful Response
     * @throws ApiError
     */
    public static resetSelfPassword(): CancelablePromise<ResetPasswordResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/self/reset-password',
            errors: {
                400: `Bad Request`,
            },
        });
    }
    /**
     * Reset a user password
     * Sends an email containing a reset password token.
     * @returns ResetPasswordResponse Successful Response
     * @throws ApiError
     */
    public static resetUserPassword({
        userId,
        accountId,
        requestBody,
    }: {
        userId: number,
        accountId?: number,
        requestBody?: ResetUserPassword,
    }): CancelablePromise<ResetPasswordResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/{user_id}/reset-password',
            path: {
                'user_id': userId,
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
     * Reset password confirmation
     * Change a user password if the reset password token is valid for that user.
     * @returns ResetPasswordConfirmResponse Successful Response
     * @throws ApiError
     */
    public static resetPasswordConfirm({
        requestBody,
    }: {
        requestBody: ResetPasswordConfirm,
    }): CancelablePromise<ResetPasswordConfirmResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/reset-password-confirm',
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Show all users in my account
     * @returns UsersResponse Successful Response
     * @throws ApiError
     */
    public static listUsers({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        filter,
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
         * - `email`
         * - `status`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
    }): CancelablePromise<UsersResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/users',
            query: {
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'filter': filter,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Create a user
     * @returns CreateUserResponse Successful Response
     * @throws ApiError
     */
    public static createUser({
        requestBody,
        accountId,
        skipVerification = false,
    }: {
        requestBody: User,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        skipVerification?: boolean,
    }): CancelablePromise<CreateUserResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users',
            query: {
                'account_id': accountId,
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
     * Show a user details
     * @returns UserResponse Successful Response
     * @throws ApiError
     */
    public static getUser({
        userId,
        accountId,
    }: {
        userId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UserResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/users/{user_id}',
            path: {
                'user_id': userId,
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
     * Delete a user
     * @returns DeleteUserResponse Successful Response
     * @throws ApiError
     */
    public static deleteUser({
        userId,
        accountId,
    }: {
        userId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteUserResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/users/{user_id}',
            path: {
                'user_id': userId,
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
     * Update a user
     * @returns PatchUserResponse Successful Response
     * @throws ApiError
     */
    public static patchUser({
        userId,
        requestBody,
        accountId,
    }: {
        userId: string,
        requestBody: PatchUser,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchUserResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/users/{user_id}',
            path: {
                'user_id': userId,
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
     * Suspend a user
     * @returns SuspendUserResponse Successful Response
     * @throws ApiError
     */
    public static suspendUser({
        userId,
        accountId,
    }: {
        userId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SuspendUserResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/{user_id}/suspend',
            path: {
                'user_id': userId,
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
     * Unsuspend a user
     * @returns SuspendUserResponse Successful Response
     * @throws ApiError
     */
    public static unsuspendUser({
        userId,
        accountId,
    }: {
        userId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SuspendUserResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/{user_id}/unsuspend',
            path: {
                'user_id': userId,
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
     * Confirm a user
     * @returns ConfirmUserResponse Successful Response
     * @throws ApiError
     */
    public static confirmUser({
        userId,
        requestBody,
    }: {
        userId: string,
        requestBody: UserConfirmation,
    }): CancelablePromise<ConfirmUserResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/{user_id}/confirm',
            path: {
                'user_id': userId,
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
     * Resend the user verification email
     * @returns ResendUserVerificationEmailResponse Successful Response
     * @throws ApiError
     */
    public static resendUserVerification({
        userId,
        accountId,
    }: {
        userId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ResendUserVerificationEmailResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/{user_id}/resend-verification-email',
            path: {
                'user_id': userId,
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
     * List active MFA methods
     * @returns ListMFAResponse Successful Response
     * @throws ApiError
     */
    public static listMfa({
        page = 1,
        perPage = 50,
        withCount = false,
    }: {
        page?: number,
        perPage?: number,
        /**
         * Include count in the response
         */
        withCount?: boolean,
    }): CancelablePromise<ListMFAResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/users/self/mfa',
            query: {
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
     * Attach an MFA method
     * @returns CreateMFAResponse Successful Response
     * @throws ApiError
     */
    public static createMfa({
        requestBody,
    }: {
        requestBody: CreateMFARequest,
    }): CancelablePromise<CreateMFAResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/self/mfa',
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Activate an MFA method
     * @returns ActivateMFAResponse Successful Response
     * @throws ApiError
     */
    public static activateMfa({
        mfaId,
        requestBody,
    }: {
        mfaId: string,
        requestBody: ActivateMFARequest,
    }): CancelablePromise<ActivateMFAResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/users/self/mfa/{mfa_id}/activate',
            path: {
                'mfa_id': mfaId,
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
     * Get MFA recovery codes
     * @returns RecoveryCodesResponse Successful Response
     * @throws ApiError
     */
    public static getMfaRecoveryCodes(): CancelablePromise<RecoveryCodesResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/users/self/mfa-recovery-codes',
            errors: {
                400: `Bad Request`,
            },
        });
    }
    /**
     * Get the MFA portal URL
     * @returns GetMFAPortalResponse Successful Response
     * @throws ApiError
     */
    public static getMfaPortal({
        returnUrl,
    }: {
        returnUrl?: string,
    }): CancelablePromise<GetMFAPortalResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/users/self/mfa-portal',
            query: {
                'return_url': returnUrl,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Remove an MFA method
     * @returns DeleteMFAResponse Successful Response
     * @throws ApiError
     */
    public static deleteMfa({
        mfaId,
    }: {
        mfaId: string,
    }): CancelablePromise<DeleteMFAResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/users/self/mfa/{mfa_id}',
            path: {
                'mfa_id': mfaId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
}
