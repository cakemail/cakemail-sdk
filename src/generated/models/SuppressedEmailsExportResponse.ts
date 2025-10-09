/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { RequestedByUser } from './RequestedByUser';
import type { TaskStatus } from './TaskStatus';
import type { TaskType } from './TaskType';
export type SuppressedEmailsExportResponse = {
    id: string;
    status: TaskStatus;
    created_on: number;
    expires_on: number;
    progress?: number;
    requested_by: RequestedByUser;
    type?: TaskType;
    description?: string;
    payload: Record<string, any>;
};

