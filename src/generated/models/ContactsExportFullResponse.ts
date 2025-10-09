/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactsExportStatus } from './ContactsExportStatus';
export type ContactsExportFullResponse = {
    id: string;
    status: ContactsExportStatus;
    description?: string;
    segment_id?: number;
    filter?: string;
    query?: string;
    fiql?: string;
    json?: Record<string, any>;
    created_on: number;
    expires_on: number;
    progress: number;
};

