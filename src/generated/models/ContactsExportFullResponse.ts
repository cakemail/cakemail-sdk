/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactsExportStatus } from './ContactsExportStatus';
export type ContactsExportFullResponse = {
    /**
     * Unique identifier for the export task
     */
    id: string;
    /**
     * Current status of the export
     */
    status: ContactsExportStatus;
    /**
     * Description of the export
     */
    description?: string;
    /**
     * ID of the segment being exported
     */
    segment_id?: number;
    /**
     * Filter query string
     */
    filter?: string;
    /**
     * SQL query used for the export
     */
    query?: string;
    /**
     * FIQL filter expression
     */
    fiql?: string;
    /**
     * JSON filter object
     */
    json?: Record<string, any>;
    /**
     * Unix timestamp when the export was created
     */
    created_on: number;
    /**
     * Unix timestamp when the export expires
     */
    expires_on: number;
    /**
     * Export progress percentage
     */
    progress: number;
};

