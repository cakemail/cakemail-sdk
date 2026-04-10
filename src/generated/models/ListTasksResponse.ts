/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Pagination } from './Pagination';
import type { TaskFullResponse } from './TaskFullResponse';
export type ListTasksResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of tasks
     */
    data: Array<TaskFullResponse>;
};

