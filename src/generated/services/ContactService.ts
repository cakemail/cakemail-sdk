/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AddInterestsToContacts } from '../models/AddInterestsToContacts';
import type { AddInterestsToMultipleContactsResponse } from '../models/AddInterestsToMultipleContactsResponse';
import type { Contact } from '../models/Contact';
import type { ContactResponse } from '../models/ContactResponse';
import type { ContactsExportDeleteResponse } from '../models/ContactsExportDeleteResponse';
import type { ContactsExportResponse } from '../models/ContactsExportResponse';
import type { ContactsExportsResponse } from '../models/ContactsExportsResponse';
import type { ContactsResponse } from '../models/ContactsResponse';
import type { CreateContactResponse } from '../models/CreateContactResponse';
import type { CreateContactsExportResponse } from '../models/CreateContactsExportResponse';
import type { DeleteContactResponse } from '../models/DeleteContactResponse';
import type { DoubleOptIn } from '../models/DoubleOptIn';
import type { DownloadContactsExportResponse } from '../models/DownloadContactsExportResponse';
import type { ImportContacts } from '../models/ImportContacts';
import type { ImportContactsResponse } from '../models/ImportContactsResponse';
import type { PatchContact } from '../models/PatchContact';
import type { PatchContactResponse } from '../models/PatchContactResponse';
import type { RemoveInterestsFromContacts } from '../models/RemoveInterestsFromContacts';
import type { RemoveInterestsFromMultipleContactsResponse } from '../models/RemoveInterestsFromMultipleContactsResponse';
import type { TagContactResponse } from '../models/TagContactResponse';
import type { TagMultipleContacts } from '../models/TagMultipleContacts';
import type { TagMultipleContactsResponse } from '../models/TagMultipleContactsResponse';
import type { Tags } from '../models/Tags';
import type { UnsubscribeContactResponse } from '../models/UnsubscribeContactResponse';
import type { UntagContactResponse } from '../models/UntagContactResponse';
import type { UntagMultipleContacts } from '../models/UntagMultipleContacts';
import type { UntagMultipleContactsResponse } from '../models/UntagMultipleContactsResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class ContactService {
    /**
     * Add interest(s) to contact(s)
     * @returns AddInterestsToMultipleContactsResponse Successful Response
     * @throws ApiError
     */
    public static addInterestsToContacts({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: AddInterestsToContacts,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<AddInterestsToMultipleContactsResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/contacts/add-interests',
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
            },
        });
    }
    /**
     * Show contacts of a list
     * @returns ContactsResponse Successful Response
     * @throws ApiError
     */
    public static listContactsOfList({
        listId,
        query,
        json,
        cursor,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
        filter,
        fiql,
    }: {
        listId: number,
        /**
         * SQL selection query (only use one of query, fiql and json)
         */
        query?: string,
        /**
         * JSON selection expression (only use one of query, fiql and json)
         */
        json?: string,
        /**
         * Cursor pagination
         */
        cursor?: string,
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
         * - `id`
         * - `email`
         * - `status`
         * - `subscribed_on`
         * - `last_bounce_type`
         * - `bounces_count`
         */
        sort?: string,
        /**
         * Valid Terms:
         * - `status`
         * - `email`
         * - `tags`
         * - `interests`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
        fiql?: string,
    }): CancelablePromise<ContactsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/contacts',
            path: {
                'list_id': listId,
            },
            query: {
                'query': query,
                'json': json,
                'cursor': cursor,
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'sort': sort,
                'filter': filter,
                'fiql': fiql,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Add a contact
     * @returns CreateContactResponse Successful Response
     * @throws ApiError
     */
    public static createContact({
        listId,
        requestBody,
        sendDoubleOptIn,
        resubscribe = true,
        accountId,
    }: {
        listId: number,
        requestBody: Contact,
        sendDoubleOptIn?: DoubleOptIn,
        resubscribe?: boolean,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateContactResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/contacts',
            path: {
                'list_id': listId,
            },
            query: {
                'send_double_opt_in': sendDoubleOptIn,
                'resubscribe': resubscribe,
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
     * Show contacts of a segment
     * @returns ContactsResponse Successful Response
     * @throws ApiError
     */
    public static listContactsOfSegment({
        segmentId,
        listId,
        query,
        json,
        cursor,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
        filter,
        fiql,
    }: {
        segmentId: number,
        listId: number,
        /**
         * SQL selection query (only use one of query, fiql and json)
         */
        query?: string,
        /**
         * JSON selection expression (only use one of query, fiql and json)
         */
        json?: string,
        /**
         * Cursor pagination
         */
        cursor?: string,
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
         * - `id`
         * - `email`
         * - `status`
         * - `subscribed_on`
         * - `last_bounce_type`
         * - `bounces_count`
         */
        sort?: string,
        /**
         * Valid Terms:
         * - `status`
         * - `email`
         * - `tags`
         * - `interests`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
        fiql?: string,
    }): CancelablePromise<ContactsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/segments/{segment_id}/contacts',
            path: {
                'segment_id': segmentId,
                'list_id': listId,
            },
            query: {
                'query': query,
                'json': json,
                'cursor': cursor,
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'sort': sort,
                'filter': filter,
                'fiql': fiql,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Tags multiple contacts
     * @returns TagMultipleContactsResponse Successful Response
     * @throws ApiError
     */
    public static tagMultipleContacts({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: TagMultipleContacts,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<TagMultipleContactsResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/contacts/tag',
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
            },
        });
    }
    /**
     * Untags multiple contacts
     * @returns UntagMultipleContactsResponse Successful Response
     * @throws ApiError
     */
    public static untagMultipleContacts({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: UntagMultipleContacts,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UntagMultipleContactsResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/contacts/untag',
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
            },
        });
    }
    /**
     * Show a contact details
     * @returns ContactResponse Successful Response
     * @throws ApiError
     */
    public static getContact({
        listId,
        contactId,
        accountId,
    }: {
        listId: number,
        contactId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ContactResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/contacts/{contact_id}',
            path: {
                'list_id': listId,
                'contact_id': contactId,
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
     * Delete a contact
     * @returns DeleteContactResponse Successful Response
     * @throws ApiError
     */
    public static deleteContact({
        listId,
        contactId,
        accountId,
    }: {
        listId: number,
        contactId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteContactResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/lists/{list_id}/contacts/{contact_id}',
            path: {
                'list_id': listId,
                'contact_id': contactId,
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
     * Update a contact
     * @returns PatchContactResponse Successful Response
     * @throws ApiError
     */
    public static patchContact({
        listId,
        contactId,
        requestBody,
        accountId,
    }: {
        listId: number,
        contactId: number,
        requestBody: PatchContact,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchContactResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/lists/{list_id}/contacts/{contact_id}',
            path: {
                'list_id': listId,
                'contact_id': contactId,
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
     * Import contacts
     * Synchronize your own list with Cakemail by importing to your active, unsubscribed or delete contacts.
     * @returns ImportContactsResponse Successful Response
     * @throws ApiError
     */
    public static importContacts({
        listId,
        requestBody,
        sendDoubleOptIn,
        accountId,
    }: {
        listId: number,
        requestBody: ImportContacts,
        sendDoubleOptIn?: DoubleOptIn,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ImportContactsResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/import-contacts',
            path: {
                'list_id': listId,
            },
            query: {
                'send_double_opt_in': sendDoubleOptIn,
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
     * Unsubscribe a contact from a list
     * @returns UnsubscribeContactResponse Successful Response
     * @throws ApiError
     */
    public static unsubscribeContact({
        listId,
        contactId,
        accountId,
    }: {
        listId: number,
        contactId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UnsubscribeContactResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/contacts/{contact_id}/unsubscribe',
            path: {
                'list_id': listId,
                'contact_id': contactId,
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
     * @deprecated
     * Tags a contact
     * @returns TagContactResponse Successful Response
     * @throws ApiError
     */
    public static tagContact({
        listId,
        contactId,
        requestBody,
        accountId,
    }: {
        listId: number,
        contactId: number,
        requestBody: Tags,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<TagContactResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/contacts/{contact_id}/tag',
            path: {
                'list_id': listId,
                'contact_id': contactId,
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
     * @deprecated
     * Untags a contact
     * @returns UntagContactResponse Successful Response
     * @throws ApiError
     */
    public static untagContact({
        listId,
        contactId,
        requestBody,
        accountId,
    }: {
        listId: number,
        contactId: number,
        requestBody: Tags,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<UntagContactResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/contacts/{contact_id}/untag',
            path: {
                'list_id': listId,
                'contact_id': contactId,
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
     * Remove interest(s) from contact(s)
     * @returns RemoveInterestsFromMultipleContactsResponse Successful Response
     * @throws ApiError
     */
    public static removeInterestsFromContacts({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: RemoveInterestsFromContacts,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<RemoveInterestsFromMultipleContactsResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/contacts/remove-interests',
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
            },
        });
    }
    /**
     * Show all Contacts Exports
     * Show all Contacts Exports.
     * @returns ContactsExportsResponse Successful Response
     * @throws ApiError
     */
    public static listContactsExports({
        listId,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
        filter,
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
        /**
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `status`
         * - `created_on`
         * - `expires_on`
         */
        sort?: string,
        /**
         * Valid Terms:
         * - `status`
         * - `progress`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
    }): CancelablePromise<ContactsExportsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/exports',
            path: {
                'list_id': listId,
            },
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
     * Create a Contacts Export
     * Create a Contacts Export to a CSV file.
     * @returns CreateContactsExportResponse Successful Response
     * @throws ApiError
     */
    public static exportContacts({
        listId,
        description,
        query,
        json,
        segmentId,
        accountId,
        filter,
        fiql,
    }: {
        listId: number,
        description?: string,
        query?: string,
        json?: string,
        segmentId?: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Valid Terms:
         * - `status`
         * - `email`
         * - `tags`
         * - `interests`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
        fiql?: string,
    }): CancelablePromise<CreateContactsExportResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/exports',
            path: {
                'list_id': listId,
            },
            query: {
                'description': description,
                'query': query,
                'json': json,
                'segment_id': segmentId,
                'account_id': accountId,
                'filter': filter,
                'fiql': fiql,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
            },
        });
    }
    /**
     * Show a Contacts Export
     * Show a Contacts Export.
     * @returns ContactsExportResponse Successful Response
     * @throws ApiError
     */
    public static getContactsExport({
        exportId,
        listId,
        accountId,
    }: {
        exportId: string,
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ContactsExportResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/exports/{export_id}',
            path: {
                'export_id': exportId,
                'list_id': listId,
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
     * Delete a Contacts Export
     * Delete a Contacts Export.
     * @returns ContactsExportDeleteResponse Successful Response
     * @throws ApiError
     */
    public static deleteContactsExport({
        exportId,
        listId,
        accountId,
    }: {
        exportId: string,
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ContactsExportDeleteResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/lists/{list_id}/exports/{export_id}',
            path: {
                'export_id': exportId,
                'list_id': listId,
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
     * Download a Contacts Export
     * Download a Contacts Export.
     * @returns DownloadContactsExportResponse Successful Response
     * @throws ApiError
     */
    public static downloadContactsExport({
        exportId,
        listId,
        accountId,
    }: {
        exportId: string,
        listId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DownloadContactsExportResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/exports/{export_id}/download',
            path: {
                'export_id': exportId,
                'list_id': listId,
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
