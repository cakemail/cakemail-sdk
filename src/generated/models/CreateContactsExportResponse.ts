/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactsExportFullResponse } from './ContactsExportFullResponse';
export type CreateContactsExportResponse = {
    /**
     * ID of the created export task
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
    data: ContactsExportFullResponse;
};

