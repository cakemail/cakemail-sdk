/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { RequestedByUser } from './RequestedByUser';
import type { TaskStatus } from './TaskStatus';
import type { TaskType } from './TaskType';
export type SuppressedEmailsExportResponse = {
    /**
     * Task id
     */
    id: string;
    /**
     * Task status
     */
    status: TaskStatus;
    /**
     * Creation date (Unix time)
     */
    created_on: number;
    /**
     * Expiration date (Unix time)
     */
    expires_on: number;
    /**
     * Task progress percentage
     */
    progress?: number;
    /**
     * User who requested the task
     */
    requested_by: RequestedByUser;
    /**
     * Task type
     */
    type?: TaskType;
    /**
     * Task description
     */
    description?: string;
    /**
     * Task parameters
     */
    payload: Record<string, any>;
};

