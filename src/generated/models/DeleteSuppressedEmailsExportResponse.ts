/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SuppressedEmailsExportResponse } from './SuppressedEmailsExportResponse';
export type DeleteSuppressedEmailsExportResponse = {
    /**
     * Export task id
     */
    id: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the export was deleted
     */
    deleted?: boolean;
    /**
     * Deleted export details
     */
    data: SuppressedEmailsExportResponse;
};

