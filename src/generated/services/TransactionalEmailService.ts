/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CreateTransactionalEmailTemplate } from '../models/CreateTransactionalEmailTemplate';
import type { CreateTransactionalEmailTemplateResponse } from '../models/CreateTransactionalEmailTemplateResponse';
import type { DeleteTransactionalEmailTemplateResponse } from '../models/DeleteTransactionalEmailTemplateResponse';
import type { Email } from '../models/Email';
import type { EmailLogsResponse } from '../models/EmailLogsResponse';
import type { EmailStatsResponse } from '../models/EmailStatsResponse';
import type { ListEmailGroupIdsResponse } from '../models/ListEmailGroupIdsResponse';
import type { ListTransactionalEmailTemplateResponse } from '../models/ListTransactionalEmailTemplateResponse';
import type { LogType } from '../models/LogType';
import type { PatchEmailGroupId } from '../models/PatchEmailGroupId';
import type { PatchEmailGroupIdResponse } from '../models/PatchEmailGroupIdResponse';
import type { RenderTransactionalEmailTemplate } from '../models/RenderTransactionalEmailTemplate';
import type { SendEmailResponse } from '../models/SendEmailResponse';
import type { SendTestTransactionalEmail } from '../models/SendTestTransactionalEmail';
import type { SendTestTransactionalEmailTemplateResponse } from '../models/SendTestTransactionalEmailTemplateResponse';
import type { SendTransactionalEmailResponse } from '../models/SendTransactionalEmailResponse';
import type { SendTransactionalEmailTemplateResponse } from '../models/SendTransactionalEmailTemplateResponse';
import type { SendTransactionalEmailToAddress } from '../models/SendTransactionalEmailToAddress';
import type { SendTransactionalEmailToContactId } from '../models/SendTransactionalEmailToContactId';
import type { ShowTransactionalEmailTemplateResponse } from '../models/ShowTransactionalEmailTemplateResponse';
import type { UpdateTransactionalEmailTemplate } from '../models/UpdateTransactionalEmailTemplate';
import type { UpdateTransactionalEmailTemplateResponse } from '../models/UpdateTransactionalEmailTemplateResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class TransactionalEmailService {
    /**
     * @deprecated
     * Send an email
     * @returns SendEmailResponse Successful Response
     * @throws ApiError
     */
    public static sendEmail({
        requestBody,
        accountId,
    }: {
        requestBody: Email,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SendEmailResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/emails',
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
     * Show email stats
     * Get aggregated email statistics for the legacy email system, including
     * send counts, opens, clicks, and bounces over a time period.
     * @returns EmailStatsResponse Successful Response
     * @throws ApiError
     */
    public static getEmailsStats({
        startTime,
        endTime,
        accountId,
    }: {
        /**
         * Start time for the report.
         */
        startTime: number,
        /**
         * End time for the report.
         */
        endTime: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<EmailStatsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/emails',
            query: {
                'account_id': accountId,
                'start_time': startTime,
                'end_time': endTime,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * @deprecated
     * Show email activity logs
     * @returns EmailLogsResponse Successful Response
     * @throws ApiError
     */
    public static getEmailLogs({
        logType,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        startTime,
        endTime,
        filter,
    }: {
        logType: LogType,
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
         * Start time for the report.
         */
        startTime?: number,
        /**
         * End time for the report.
         */
        endTime?: number,
        /**
         * Valid Terms:
         * - `group_id`
         * - `email`
         * - `email_id`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
    }): CancelablePromise<EmailLogsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/logs/emails',
            query: {
                'log_type': logType,
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'start_time': startTime,
                'end_time': endTime,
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
     * @deprecated
     * List Email Group Ids
     * @returns ListEmailGroupIdsResponse Successful Response
     * @throws ApiError
     */
    public static listEmailGroupIds({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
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
    }): CancelablePromise<ListEmailGroupIdsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/email-group-ids',
            query: {
                'account_id': accountId,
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
     * @deprecated
     * Edit an Email Group Id
     * @returns PatchEmailGroupIdResponse Successful Response
     * @throws ApiError
     */
    public static patchEmailGroupId({
        groupId,
        requestBody,
        accountId,
    }: {
        /**
         * The ID of the group to edit
         */
        groupId: number,
        requestBody: PatchEmailGroupId,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchEmailGroupIdResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/email-group-ids/{group_id}',
            path: {
                'group_id': groupId,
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
     * @deprecated
     * List Transactional Email Templates
     * List Transactional Email Templates
     * @returns ListTransactionalEmailTemplateResponse Successful Response
     * @throws ApiError
     */
    public static listTransactionalEmailTemplates({
        listId,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
    }: {
        listId: number,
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
    }): CancelablePromise<ListTransactionalEmailTemplateResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/transactional-email-templates',
            path: {
                'list_id': listId,
            },
            query: {
                'account_id': accountId,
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
     * @deprecated
     * Create a Transactional Email Template
     * Create a Transactional Email Template
     * @returns CreateTransactionalEmailTemplateResponse Successful Response
     * @throws ApiError
     */
    public static createTransactionalEmailTemplate({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: CreateTransactionalEmailTemplate,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateTransactionalEmailTemplateResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/transactional-email-templates',
            path: {
                'list_id': listId,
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
     * @deprecated
     * Show a Transactional Email Template
     * Show a Transactional Email Template
     * @returns ShowTransactionalEmailTemplateResponse Successful Response
     * @throws ApiError
     */
    public static showTransactionalEmailTemplate({
        listId,
        transactionalEmailTemplateId,
        accountId,
    }: {
        listId: number,
        transactionalEmailTemplateId: number,
        accountId?: number,
    }): CancelablePromise<ShowTransactionalEmailTemplateResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/transactional-email-templates/{transactional_email_template_id}',
            path: {
                'list_id': listId,
                'transactional_email_template_id': transactionalEmailTemplateId,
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
     * @deprecated
     * Delete a Transactional Email Template
     * Delete a Transactional Email Template
     * @returns DeleteTransactionalEmailTemplateResponse Successful Response
     * @throws ApiError
     */
    public static deleteTransactionalEmailTemplate({
        listId,
        transactionalEmailTemplateId,
        accountId,
    }: {
        listId: number,
        transactionalEmailTemplateId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteTransactionalEmailTemplateResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/lists/{list_id}/transactional-email-templates/{transactional_email_template_id}',
            path: {
                'list_id': listId,
                'transactional_email_template_id': transactionalEmailTemplateId,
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
     * @deprecated
     * Update a Transactional Email Template
     * Update a Transactional Email Template
     * @returns UpdateTransactionalEmailTemplateResponse Successful Response
     * @throws ApiError
     */
    public static updateTransactionalEmailTemplate({
        listId,
        transactionalEmailTemplateId,
        requestBody,
        accountId,
    }: {
        listId: number,
        transactionalEmailTemplateId: number,
        requestBody: UpdateTransactionalEmailTemplate,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UpdateTransactionalEmailTemplateResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/lists/{list_id}/transactional-email-templates/{transactional_email_template_id}',
            path: {
                'list_id': listId,
                'transactional_email_template_id': transactionalEmailTemplateId,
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
     * @deprecated
     * Send a Transactional Email from a Template to a contact
     * Send a Transactional Email from a Template to a single contact in the list.
     *
     * If you need to send to multiple contacts at once, you should use the Campaigns API, which are designed for
     * bulk sending.
     * @returns any Successful Response
     * @throws ApiError
     */
    public static sendTransactionalEmail({
        listId,
        transactionalEmailTemplateId,
        requestBody,
        accountId,
    }: {
        listId: number,
        transactionalEmailTemplateId: number,
        requestBody: (SendTransactionalEmailToContactId | SendTransactionalEmailToAddress),
        accountId?: number,
    }): CancelablePromise<(SendTransactionalEmailTemplateResponse | SendTransactionalEmailResponse)> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/transactional-email-templates/{transactional_email_template_id}/send',
            path: {
                'list_id': listId,
                'transactional_email_template_id': transactionalEmailTemplateId,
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
     * @deprecated
     * Send a Test Transactional Email from a Template
     * Send a Test Transactional Email from a Template
     * @returns SendTestTransactionalEmailTemplateResponse Successful Response
     * @throws ApiError
     */
    public static sendTestTransactionalEmail({
        listId,
        transactionalEmailTemplateId,
        requestBody,
        accountId,
    }: {
        listId: number,
        transactionalEmailTemplateId: number,
        requestBody: SendTestTransactionalEmail,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SendTestTransactionalEmailTemplateResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/transactional-email-templates/{transactional_email_template_id}/send-test',
            path: {
                'list_id': listId,
                'transactional_email_template_id': transactionalEmailTemplateId,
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
     * @deprecated
     * Render a Transactional Email Template
     * Render a Transactional Email Template
     * @returns string Successful Response
     * @throws ApiError
     */
    public static renderTransactionalEmailTemplate({
        listId,
        transactionalEmailTemplateId,
        requestBody,
        accountId,
    }: {
        listId: number,
        transactionalEmailTemplateId: number,
        requestBody: RenderTransactionalEmailTemplate,
        accountId?: number,
    }): CancelablePromise<string> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/transactional-email-templates/{transactional_email_template_id}/render',
            path: {
                'list_id': listId,
                'transactional_email_template_id': transactionalEmailTemplateId,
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
}
