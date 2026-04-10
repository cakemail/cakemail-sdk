/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListTasksResponse } from '../models/ListTasksResponse';
import type { TaskResponse } from '../models/TaskResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class TaskService {
    /**
     * Show all asynchronous Tasks
     * Show all asynchronous Task.
     * @returns ListTasksResponse Successful Response
     * @throws ApiError
     */
    public static listTasks({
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
         * - `status`
         * - `created_on`
         * - `expires_on`
         */
        sort?: string,
        /**
         * Valid Terms:
         * - `type`
         * - `status`
         * - `list_id`
         * - `progress`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
    }): CancelablePromise<ListTasksResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/tasks',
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
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show an asynchronous Task
     * Show an asynchronous Task.
     * @returns TaskResponse Successful Response
     * @throws ApiError
     */
    public static getTask({
        taskId,
        accountId,
    }: {
        taskId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<TaskResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/tasks/{task_id}',
            path: {
                'task_id': taskId,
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
     * Delete an asynchronous Task
     * Delete an asynchronous Task.
     * @returns TaskResponse Successful Response
     * @throws ApiError
     */
    public static deleteTask({
        taskId,
        accountId,
    }: {
        taskId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<TaskResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/tasks/{task_id}',
            path: {
                'task_id': taskId,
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
