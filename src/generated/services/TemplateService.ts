/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { DeleteTemplateResponse } from '../models/DeleteTemplateResponse';
import type { PatchTemplate } from '../models/PatchTemplate';
import type { PatchTemplateResponse } from '../models/PatchTemplateResponse';
import type { TemplateCreate } from '../models/TemplateCreate';
import type { TemplateCreated } from '../models/TemplateCreated';
import type { TemplateResponse } from '../models/TemplateResponse';
import type { TemplatesResponse } from '../models/TemplatesResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class TemplateService {
    /**
     * Show all templates
     * List all templates in the account. Results can be filtered by name
     * and sorted by name or creation date.
     * @returns TemplatesResponse Successful Response
     * @throws ApiError
     */
    public static listTemplates({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        filter,
        sort = 'id',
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
         * - `tag`
         * - `not_tag`
         * - `name`
         * - `is_owner`
         * - `is_not_owner`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
        /**
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `id`
         * - `created_on`
         * - `updated_on`
         * - `name`
         */
        sort?: string,
    }): CancelablePromise<TemplatesResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/templates',
            query: {
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'filter': filter,
                'sort': sort,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Create a template
     * Create a new email template with content (HTML, text, and/or JSON),
     * a subject line, and optional tags for organization.
     * @returns TemplateCreated Successful Response
     * @throws ApiError
     */
    public static createTemplate({
        requestBody,
        accountId,
    }: {
        requestBody: TemplateCreate,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<TemplateCreated> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/templates',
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
     * Get a template
     * Retrieve the full details of a template, including its content
     * (HTML, text, JSON), metadata, tags, and sharing configuration.
     * @returns TemplateResponse Successful Response
     * @throws ApiError
     */
    public static getTemplate({
        templateId,
        accountId,
    }: {
        templateId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<TemplateResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/templates/{template_id}',
            path: {
                'template_id': templateId,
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
     * Delete a template
     * Delete a template. Campaigns that were created from this template
     * are not affected — they retain their own copy of the content.
     * @returns DeleteTemplateResponse Successful Response
     * @throws ApiError
     */
    public static deleteTemplate({
        templateId,
        accountId,
    }: {
        templateId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteTemplateResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/templates/{template_id}',
            path: {
                'template_id': templateId,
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
     * Update a template
     * Update a template's name, content, or description. All fields are
     * optional — only provided fields are updated.
     * @returns PatchTemplateResponse Successful Response
     * @throws ApiError
     */
    public static patchTemplate({
        templateId,
        requestBody,
        accountId,
    }: {
        templateId: number,
        requestBody: PatchTemplate,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchTemplateResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/templates/{template_id}',
            path: {
                'template_id': templateId,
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
     * Render a template
     * Render a template's HTML content with merge tags replaced. Returns
     * the final HTML as it would appear when used in a campaign.
     * @returns string Successful Response
     * @throws ApiError
     */
    public static renderTemplate({
        templateId,
        accountId,
    }: {
        templateId: number,
        accountId?: number,
    }): CancelablePromise<string> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/templates/{template_id}/render',
            path: {
                'template_id': templateId,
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
}
