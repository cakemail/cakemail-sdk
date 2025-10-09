/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CreateForm } from '../models/CreateForm';
import type { CreateFormResponse } from '../models/CreateFormResponse';
import type { DeleteFormResponse } from '../models/DeleteFormResponse';
import type { FormResponse } from '../models/FormResponse';
import type { FormsResponse } from '../models/FormsResponse';
import type { PatchForm } from '../models/PatchForm';
import type { PatchFormResponse } from '../models/PatchFormResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class FormService {
    /**
     * Show all forms
     * @returns FormsResponse Successful Response
     * @throws ApiError
     */
    public static listForms({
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
         * - `language`
         * - `created_on`
         * - `last_updated_on`
         * - `list_id`
         * - `status`
         */
        sort?: string,
    }): CancelablePromise<FormsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/forms',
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
     * Create a form
     * @returns CreateFormResponse Successful Response
     * @throws ApiError
     */
    public static createForm({
        requestBody,
        accountId,
    }: {
        requestBody: CreateForm,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateFormResponse> {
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
     * @returns FormResponse Successful Response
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
    }): CancelablePromise<FormResponse> {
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
     * @returns PatchFormResponse Successful Response
     * @throws ApiError
     */
    public static patchForm({
        formId,
        requestBody,
        accountId,
    }: {
        formId: string,
        requestBody: PatchForm,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchFormResponse> {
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
}
