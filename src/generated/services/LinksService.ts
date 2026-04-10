/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { LinkInfoResponse } from '../models/LinkInfoResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class LinksService {
    /**
     * Show a link information
     * Retrieve the details of a tracked link.
     * @returns LinkInfoResponse Successful Response
     * @throws ApiError
     */
    public static getLink({
        linkId,
        accountId,
    }: {
        linkId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<LinkInfoResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/links/{link_id}',
            path: {
                'link_id': linkId,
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
