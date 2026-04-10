/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CreateSuppressedEmailResponse } from '../models/CreateSuppressedEmailResponse';
import type { CreateSuppressedEmailsExportResponse } from '../models/CreateSuppressedEmailsExportResponse';
import type { DeleteSuppressedEmailResponse } from '../models/DeleteSuppressedEmailResponse';
import type { DeleteSuppressedEmailsExportResponse } from '../models/DeleteSuppressedEmailsExportResponse';
import type { DownloadSuppressedEmailsExportResponse } from '../models/DownloadSuppressedEmailsExportResponse';
import type { GetSuppressedEmailsExportResponse } from '../models/GetSuppressedEmailsExportResponse';
import type { ListSuppressedEmailsExportsResponse } from '../models/ListSuppressedEmailsExportsResponse';
import type { SuppressedEmail } from '../models/SuppressedEmail';
import type { SuppressedEmailsResponse } from '../models/SuppressedEmailsResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class SuppressedEmailService {
    /**
     * Show all suppressed emails
     * List all suppressed email addresses in the account.
     * @returns SuppressedEmailsResponse Successful Response
     * @throws ApiError
     */
    public static listSuppressedEmails({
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
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
    }): CancelablePromise<SuppressedEmailsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/suppressed-emails',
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
     * Add a suppressed email
     * Add an email address to the suppression list. Suppressed addresses
     * are blocked from receiving any messages across all lists.
     * @returns CreateSuppressedEmailResponse Successful Response
     * @throws ApiError
     */
    public static createSuppressedEmail({
        requestBody,
        accountId,
    }: {
        requestBody: SuppressedEmail,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateSuppressedEmailResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/suppressed-emails',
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
     * Delete a suppressed email
     * Remove an email address from the suppression list,
     * allowing it to receive messages again.
     * @returns DeleteSuppressedEmailResponse Successful Response
     * @throws ApiError
     */
    public static deleteSuppressedEmail({
        email,
        accountId,
    }: {
        /**
         * Full email, a local part wildcard or a domain wildcard. Examples: *@domain.com, john@*, john@domain.com
         */
        email: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteSuppressedEmailResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/suppressed-emails/{email}',
            path: {
                'email': email,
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
     * Show all Suppressed Emails Export
     * Show all Suppressed Emails Export.
     * @returns ListSuppressedEmailsExportsResponse Successful Response
     * @throws ApiError
     */
    public static listSuppressedEmailsExport({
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
    }): CancelablePromise<ListSuppressedEmailsExportsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/suppressed-emails-exports',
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
     * Create a Suppressed Emails Export
     * Create a Suppressed Emails Export to a CSV file.
     * @returns CreateSuppressedEmailsExportResponse Successful Response
     * @throws ApiError
     */
    public static createSuppressedEmailsExport({
        description,
        accountId,
    }: {
        description?: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateSuppressedEmailsExportResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/reports/suppressed-emails-exports',
            query: {
                'description': description,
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
     * Show a Suppressed Emails Export
     * Show a Suppressed Emails Export.
     * @returns GetSuppressedEmailsExportResponse Successful Response
     * @throws ApiError
     */
    public static getSuppressedEmailsExport({
        exportId,
        accountId,
    }: {
        exportId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<GetSuppressedEmailsExportResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/suppressed-emails-exports/{export_id}',
            path: {
                'export_id': exportId,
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
     * Delete a Suppressed Emails Export
     * Delete a Suppressed Emails Export.
     * @returns DeleteSuppressedEmailsExportResponse Successful Response
     * @throws ApiError
     */
    public static deleteSuppressedEmailsExport({
        exportId,
        accountId,
    }: {
        exportId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteSuppressedEmailsExportResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/reports/suppressed-emails-exports/{export_id}',
            path: {
                'export_id': exportId,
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
     * Download a suppressed emails export
     * Returns the URL to download the exported CSV file.
     * @returns DownloadSuppressedEmailsExportResponse Successful Response
     * @throws ApiError
     */
    public static suppressedEmailsExportDownload({
        exportId,
        accountId,
    }: {
        exportId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DownloadSuppressedEmailsExportResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/reports/suppressed-emails-exports/{export_id}/download',
            path: {
                'export_id': exportId,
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
