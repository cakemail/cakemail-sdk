/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ConfirmSender } from '../models/ConfirmSender';
import type { ConfirmSenderResponse } from '../models/ConfirmSenderResponse';
import type { CreateSender } from '../models/CreateSender';
import type { CreateSenderResponse } from '../models/CreateSenderResponse';
import type { DeleteSenderResponse } from '../models/DeleteSenderResponse';
import type { PatchSenderResponse } from '../models/PatchSenderResponse';
import type { ResendConfirmationEmailResponse } from '../models/ResendConfirmationEmailResponse';
import type { SenderResponse } from '../models/SenderResponse';
import type { SendersResponse } from '../models/SendersResponse';
import type { UpdateSender } from '../models/UpdateSender';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class SenderService {
    /**
     * Show all senders
     * @returns SendersResponse Successful Response
     * @throws ApiError
     */
    public static listSenders({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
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
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `name`
         * - `email`
         * - `confirmed`
         */
        sort?: string,
    }): CancelablePromise<SendersResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/brands/default/senders',
            query: {
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'sort': sort,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Add a sender
     * @returns CreateSenderResponse Successful Response
     * @throws ApiError
     */
    public static createSender({
        requestBody,
        accountId,
    }: {
        requestBody: CreateSender,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateSenderResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/brands/default/senders',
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
     * Show a sender details
     * @returns SenderResponse Successful Response
     * @throws ApiError
     */
    public static getSender({
        senderId,
        accountId,
    }: {
        senderId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SenderResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/brands/default/senders/{sender_id}',
            path: {
                'sender_id': senderId,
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
     * Delete a sender
     * @returns DeleteSenderResponse Successful Response
     * @throws ApiError
     */
    public static deleteSender({
        senderId,
        accountId,
    }: {
        senderId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteSenderResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/brands/default/senders/{sender_id}',
            path: {
                'sender_id': senderId,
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
     * Update a sender
     * @returns PatchSenderResponse Successful Response
     * @throws ApiError
     */
    public static patchSender({
        senderId,
        requestBody,
        accountId,
    }: {
        senderId: string,
        requestBody: UpdateSender,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchSenderResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/brands/default/senders/{sender_id}',
            path: {
                'sender_id': senderId,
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
     * Confirm a sender
     * @returns ConfirmSenderResponse Successful Response
     * @throws ApiError
     */
    public static confirmSender({
        requestBody,
    }: {
        requestBody: ConfirmSender,
    }): CancelablePromise<ConfirmSenderResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/brands/default/senders/confirm-email',
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Resend confirmation email
     * @returns ResendConfirmationEmailResponse Successful Response
     * @throws ApiError
     */
    public static resendConfirmationEmail({
        senderId,
        accountId,
    }: {
        senderId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ResendConfirmationEmailResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/brands/default/senders/{sender_id}/resend-confirmation-email',
            path: {
                'sender_id': senderId,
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
}
