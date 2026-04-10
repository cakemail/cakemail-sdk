/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactsExportFullResponse } from './ContactsExportFullResponse';
export type ContactsExportDeleteResponse = {
    /**
     * ID of the deleted export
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
    data: ContactsExportFullResponse;
};

