/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CreateSegmentResponse } from '../models/CreateSegmentResponse';
import type { DeleteSegmentResponse } from '../models/DeleteSegmentResponse';
import type { PatchSegmentResponse } from '../models/PatchSegmentResponse';
import type { Segment } from '../models/Segment';
import type { SegmentResponse } from '../models/SegmentResponse';
import type { SegmentsResponse } from '../models/SegmentsResponse';
import type { UpdateSegment } from '../models/UpdateSegment';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class SegmentService {
    /**
     * Show all segments
     * @returns SegmentsResponse Successful Response
     * @throws ApiError
     */
    public static listSegments({
        listId,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        sort,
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
         * - `id`
         * - `name`
         * - `created_on`
         */
        sort?: string,
    }): CancelablePromise<SegmentsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/segments',
            path: {
                'list_id': listId,
            },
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
     * Create a segment
     * @returns CreateSegmentResponse Successful Response
     * @throws ApiError
     */
    public static createSegment({
        listId,
        requestBody,
        accountId,
    }: {
        listId: number,
        requestBody: Segment,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateSegmentResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/lists/{list_id}/segments',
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
     * Show a segment details
     * @returns SegmentResponse Successful Response
     * @throws ApiError
     */
    public static getSegment({
        listId,
        segmentId,
        accountId,
    }: {
        listId: number,
        segmentId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SegmentResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/lists/{list_id}/segments/{segment_id}',
            path: {
                'list_id': listId,
                'segment_id': segmentId,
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
     * Delete a segment
     * @returns DeleteSegmentResponse Successful Response
     * @throws ApiError
     */
    public static deleteSegment({
        listId,
        segmentId,
        accountId,
    }: {
        listId: number,
        segmentId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteSegmentResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/lists/{list_id}/segments/{segment_id}',
            path: {
                'list_id': listId,
                'segment_id': segmentId,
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
     * Update a segment
     * @returns PatchSegmentResponse Successful Response
     * @throws ApiError
     */
    public static patchSegment({
        listId,
        segmentId,
        requestBody,
        accountId,
    }: {
        listId: number,
        segmentId: number,
        requestBody: UpdateSegment,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchSegmentResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/lists/{list_id}/segments/{segment_id}',
            path: {
                'list_id': listId,
                'segment_id': segmentId,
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
