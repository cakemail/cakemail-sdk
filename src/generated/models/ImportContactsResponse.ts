/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactFullResponse } from './ContactFullResponse';
import type { ContactSimpleResponse } from './ContactSimpleResponse';
import type { ImportContactInvalidCustomAttributeErrorResponse } from './ImportContactInvalidCustomAttributeErrorResponse';
import type { ImportContactNotFoundErrorResponse } from './ImportContactNotFoundErrorResponse';
import type { ImportContactUnknownErrorResponse } from './ImportContactUnknownErrorResponse';
export type ImportContactsResponse = {
    /**
     * Unique identifier for this import batch
     */
    import_id?: string;
    /**
     * IDs of successfully imported contacts
     */
    id: Array<number>;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the import succeeded
     */
    imported?: boolean;
    /**
     * Imported contact details
     */
    data?: Array<(ContactFullResponse | ContactSimpleResponse)>;
    /**
     * Errors encountered during import
     */
    errors?: Array<(ImportContactNotFoundErrorResponse | ImportContactInvalidCustomAttributeErrorResponse | ImportContactUnknownErrorResponse)>;
};

