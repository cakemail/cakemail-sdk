/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListLogsExportRequestedBy } from './ListLogsExportRequestedBy';
import type { ListLogsExportStatus } from './ListLogsExportStatus';
export type ListLogsExportFullResponse = {
    id: string;
    list_id: number;
    status: ListLogsExportStatus;
    description?: string;
    requested_by: ListLogsExportRequestedBy;
    created_on: number;
    expires_on: number;
    progress: number;
};

