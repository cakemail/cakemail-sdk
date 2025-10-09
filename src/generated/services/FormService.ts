/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Body_submitForm } from '../models/Body_submitForm';
import type { CreateEnhancedForm } from '../models/CreateEnhancedForm';
import type { CreateForm } from '../models/CreateForm';
import type { DeleteFormResponse } from '../models/DeleteFormResponse';
import type { DisableFormResponse } from '../models/DisableFormResponse';
import type { EnableFormResponse } from '../models/EnableFormResponse';
import type { PatchEnhancedForm } from '../models/PatchEnhancedForm';
import type { PatchForm } from '../models/PatchForm';
import type { RenderFormResponse } from '../models/RenderFormResponse';
import type { SubmitFormResponse } from '../models/SubmitFormResponse';
import type { UnifiedCreateFormResponse } from '../models/UnifiedCreateFormResponse';
import type { UnifiedFormResponse } from '../models/UnifiedFormResponse';
import type { UnifiedFormsResponse } from '../models/UnifiedFormsResponse';
import type { UnifiedPatchFormResponse } from '../models/UnifiedPatchFormResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class FormService {
    /**
     * Show all forms
     * @returns UnifiedFormsResponse Successful Response
     * @throws ApiError
     */
    public static listForms({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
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
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `name`
         * - `language`
         * - `created_on`
         * - `last_updated_on`
         * - `list_id`
         * - `status`
         * - `enabled`
         * - `updated_on`
         * - `published_on`
         * - `branding`
         */
        sort?: string,
        /**
         * Valid Terms:
         * - `name`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
    }): CancelablePromise<UnifiedFormsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/forms',
            query: {
                'account_id': accountId,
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
     * Create a form
     * @returns UnifiedCreateFormResponse Successful Response
     * @throws ApiError
     */
    public static createForm({
        requestBody,
        accountId,
    }: {
        requestBody: (CreateForm | CreateEnhancedForm),
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UnifiedCreateFormResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/forms',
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
     * Show a form details
     * @returns UnifiedFormResponse Successful Response
     * @throws ApiError
     */
    public static getForm({
        formId,
        accountId,
    }: {
        formId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UnifiedFormResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/forms/{form_id}',
            path: {
                'form_id': formId,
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
     * Delete a form
     * @returns DeleteFormResponse Successful Response
     * @throws ApiError
     */
    public static deleteForm({
        formId,
        accountId,
    }: {
        formId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteFormResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/forms/{form_id}',
            path: {
                'form_id': formId,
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
     * Update a form
     * @returns UnifiedPatchFormResponse Successful Response
     * @throws ApiError
     */
    public static patchForm({
        formId,
        requestBody,
        accountId,
    }: {
        formId: string,
        requestBody: (PatchForm | PatchEnhancedForm),
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UnifiedPatchFormResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/forms/{form_id}',
            path: {
                'form_id': formId,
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
     * Publish a form
     * @returns UnifiedFormResponse Successful Response
     * @throws ApiError
     */
    public static publishForm({
        formId,
        accountId,
    }: {
        formId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UnifiedFormResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/forms/{form_id}/publish',
            path: {
                'form_id': formId,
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
     * Render a form
     * @returns RenderFormResponse Successful Response
     * @throws ApiError
     */
    public static renderForm({
        formId,
        published = false,
        accountId,
    }: {
        formId: string,
        /**
         * Render the published content of the form
         */
        published?: boolean,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<RenderFormResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/forms/{form_id}/render',
            path: {
                'form_id': formId,
            },
            query: {
                'published': published,
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Submit a form
     * @returns SubmitFormResponse Successful Response
     * @throws ApiError
     */
    public static submitForm({
        token,
        formData,
    }: {
        token: string,
        formData: Body_submitForm,
    }): CancelablePromise<SubmitFormResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/form_submission/{token}',
            path: {
                'token': token,
            },
            formData: formData,
            mediaType: 'application/x-www-form-urlencoded',
            errors: {
                302: `Redirect to the form's redirect URL, if present`,
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Disable a form
     * @returns DisableFormResponse Successful Response
     * @throws ApiError
     */
    public static disableForm({
        formId,
        accountId,
    }: {
        formId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DisableFormResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/forms/{form_id}/disable',
            path: {
                'form_id': formId,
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
     * Enable a form
     * @returns EnableFormResponse Successful Response
     * @throws ApiError
     */
    public static enableForm({
        formId,
        accountId,
    }: {
        formId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<EnableFormResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/forms/{form_id}/enable',
            path: {
                'form_id': formId,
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
