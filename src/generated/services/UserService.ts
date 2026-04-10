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
     * Retrieve the profile of the currently authenticated user, including
     * name, email, language, timezone, and activity timestamps.
     * @returns UserResponse Successful Response
     * @throws ApiError
     */
    public static getSelfUser(): CancelablePromise<UserResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/users/self',
            errors: {
                400: `Bad Request`,
                500: `Internal Server Error`,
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
                500: `Internal Server Error`,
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
                500: `Internal Server Error`,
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
                500: `Internal Server Error`,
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show all users in my account
     * List all users in the authenticated user's account. Results can be
     * filtered by status (active, suspended, or pending) and by email address.
     * Pending users are those who have been invited but have not yet confirmed
     * their account.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Create a user
     * Create a new user in the account. By default, the user is created in a
     * pending state and a verification email is sent. The user must confirm
     * their account by following the link in the email and setting a password.
     *
     * Accounts with the appropriate permissions can skip email verification
     * and create confirmed users directly by providing a password in the request.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show a user details
     * Retrieve a user's details by ID. Accepts both confirmed user IDs (numeric)
     * and pending user IDs (alphanumeric). Pending users are those who have been
     * invited but have not yet completed email verification.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Delete a user
     * Delete a user from the account. Works for both confirmed users (numeric ID)
     * and pending users (alphanumeric ID) who have not yet completed verification.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Update a user
     * Update a user's profile. All fields are optional — only provided fields
     * are updated. To change a password, the user's current password must be
     * verified unless the caller has admin-level override permissions.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Suspend a user
     * Suspend a user, preventing them from logging in or performing any actions.
     * The user's data is preserved and can be restored by unsuspending.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Unsuspend a user
     * Restore a previously suspended user, allowing them to log in and
     * perform actions again.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Confirm a user
     * Confirm a pending user using the confirmation hash from the verification
     * email. The user must set a password that meets the account's strength
     * requirements. Once confirmed, the user can log in and access the platform.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Resend the user verification email
     * Resend the verification email to a pending user who has not yet confirmed
     * their account. Rate-limited to prevent abuse.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * List active MFA methods
     * List all multi-factor authentication methods configured for the
     * authenticated user, including their type and activation status.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Attach an MFA method
     * Register a new MFA method for the authenticated user. Currently supports
     * TOTP (time-based one-time password) via authenticator apps. Returns a
     * QR code and secret key for setup. The method must be activated with a
     * valid code before it takes effect.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Activate an MFA method
     * Activate a previously registered MFA method by verifying a code generated
     * by the authenticator app. Once activated, the user will be required to
     * complete an MFA challenge on every login.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Get MFA recovery codes
     * Retrieve the MFA recovery codes for the authenticated user. Recovery codes
     * are single-use codes that can be used to log in if the user loses access
     * to their authenticator app. Each code is a 12-character hexadecimal string.
     * @returns RecoveryCodesResponse Successful Response
     * @throws ApiError
     */
    public static getMfaRecoveryCodes(): CancelablePromise<RecoveryCodesResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/users/self/mfa-recovery-codes',
            errors: {
                400: `Bad Request`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Get the MFA portal URL
     * Get a URL to the MFA management portal where the user can manage their
     * authentication methods. Optionally provide a `return_url` to redirect
     * the user back after they complete their changes.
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Remove an MFA method
     * Remove an MFA method from the authenticated user's account. If this is
     * the user's only active MFA method, MFA will be disabled for their account.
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
                500: `Internal Server Error`,
            },
        });
    }
}
