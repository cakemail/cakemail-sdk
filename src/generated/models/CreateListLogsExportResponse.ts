/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListLogsExportFullResponse } from './ListLogsExportFullResponse';
export type CreateListLogsExportResponse = {
    /**
     * Export task id
     */
    id: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the export was created
     */
    created?: boolean;
    /**
     * Created export details
     */
    data: ListLogsExportFullResponse;
};

