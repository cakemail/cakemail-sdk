/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CreateTag } from '../models/CreateTag';
import type { CreateTagResponse } from '../models/CreateTagResponse';
import type { DeleteTagResponse } from '../models/DeleteTagResponse';
import type { PatchTag } from '../models/PatchTag';
import type { PatchTagResponse } from '../models/PatchTagResponse';
import type { TagResponse } from '../models/TagResponse';
import type { TagsResponse } from '../models/TagsResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class TagsService {
    /**
     * Show a Contact Tag
     * Retrieve the details of a contact tag.
     * @returns TagResponse Successful Response
     * @throws ApiError
     */
    public static showTag({
        tag,
        accountId,
    }: {
        tag: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<TagResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/tags/{tag}',
            path: {
                'tag': tag,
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
     * Delete a Contact Tag
     * Delete a contact tag. The tag is removed from all contacts that had it.
     * @returns DeleteTagResponse Successful Response
     * @throws ApiError
     */
    public static deleteTag({
        tag,
        accountId,
    }: {
        tag: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteTagResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/tags/{tag}',
            path: {
                'tag': tag,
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
     * Edit a Contact Tag
     * Update a contact tag's name.
     * @returns PatchTagResponse Successful Response
     * @throws ApiError
     */
    public static patchTag({
        tag,
        requestBody,
        accountId,
    }: {
        tag: string,
        requestBody: PatchTag,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchTagResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/tags/{tag}',
            path: {
                'tag': tag,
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
     * List Contact Tags
     * List all contact tags in the account.
     * @returns TagsResponse Successful Response
     * @throws ApiError
     */
    public static listTags({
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
    }): CancelablePromise<TagsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/tags',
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
     * Create a Contact Tag
     * Create a new contact tag.
     * @returns CreateTagResponse Successful Response
     * @throws ApiError
     */
    public static createTag({
        requestBody,
        accountId,
    }: {
        requestBody: CreateTag,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateTagResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/tags',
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
