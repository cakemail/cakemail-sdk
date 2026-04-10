/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListLogsExportRequestedBy } from './ListLogsExportRequestedBy';
import type { ListLogsExportStatus } from './ListLogsExportStatus';
export type ListLogsExportFullResponse = {
    /**
     * Export task id
     */
    id: string;
    /**
     * List id
     */
    list_id: number;
    /**
     * Export status
     */
    status: ListLogsExportStatus;
    /**
     * Export description
     */
    description?: string;
    /**
     * User who requested the export
     */
    requested_by: ListLogsExportRequestedBy;
    /**
     * Creation date (Unix time)
     */
    created_on: number;
    /**
     * Expiration date (Unix time)
     */
    expires_on: number;
    /**
     * Export progress percentage
     */
    progress: number;
};

