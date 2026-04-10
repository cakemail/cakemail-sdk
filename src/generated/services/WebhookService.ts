/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ArchiveWebhookResponse } from '../models/ArchiveWebhookResponse';
import type { CreateWebhook } from '../models/CreateWebhook';
import type { CreateWebhookResponse } from '../models/CreateWebhookResponse';
import type { ListWebhooksResponse } from '../models/ListWebhooksResponse';
import type { PatchWebhook } from '../models/PatchWebhook';
import type { PatchWebhookResponse } from '../models/PatchWebhookResponse';
import type { UnArchiveWebhookResponse } from '../models/UnArchiveWebhookResponse';
import type { WebhookResponse } from '../models/WebhookResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class WebhookService {
    /**
     * List all webhooks
     * List all webhooks configured for the account, including their event filters and status.
     * @returns ListWebhooksResponse Successful Response
     * @throws ApiError
     */
    public static listWebhooks({
        withArchived = false,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
    }: {
        withArchived?: boolean,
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
    }): CancelablePromise<ListWebhooksResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/webhooks',
            query: {
                'with_archived': withArchived,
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
     * Create a webhook
     * Create a new webhook. Specify a destination URL and the event types to subscribe to.
     * @returns CreateWebhookResponse Successful Response
     * @throws ApiError
     */
    public static createWebhook({
        requestBody,
        accountId,
    }: {
        requestBody: CreateWebhook,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateWebhookResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/webhooks',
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
     * Archive a webhook
     * Archive a webhook, stopping event delivery. The webhook can be unarchived later.
     * @returns ArchiveWebhookResponse Successful Response
     * @throws ApiError
     */
    public static archiveWebhook({
        webhookId,
        accountId,
    }: {
        webhookId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ArchiveWebhookResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/webhooks/{webhook_id}/archive',
            path: {
                'webhook_id': webhookId,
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
     * Unarchive a webhook
     * Restore an archived webhook, resuming event delivery.
     * @returns UnArchiveWebhookResponse Successful Response
     * @throws ApiError
     */
    public static unarchiveWebhook({
        webhookId,
        accountId,
    }: {
        webhookId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UnArchiveWebhookResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/webhooks/{webhook_id}/unarchive',
            path: {
                'webhook_id': webhookId,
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
     * Show a webhook
     * Retrieve the details of a webhook, including its URL, event filters, and delivery status.
     * @returns WebhookResponse Successful Response
     * @throws ApiError
     */
    public static getWebhook({
        webhookId,
        accountId,
    }: {
        webhookId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<WebhookResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/webhooks/{webhook_id}',
            path: {
                'webhook_id': webhookId,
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
     * Patch a webhook
     * Update a webhook's URL or event filters.
     * @returns PatchWebhookResponse Successful Response
     * @throws ApiError
     */
    public static patchWebhook({
        webhookId,
        requestBody,
        accountId,
    }: {
        webhookId: string,
        requestBody: PatchWebhook,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchWebhookResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/webhooks/{webhook_id}',
            path: {
                'webhook_id': webhookId,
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
