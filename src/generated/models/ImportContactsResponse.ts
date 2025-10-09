/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactFullResponse } from './ContactFullResponse';
import type { ImportContactInvalidCustomAttributeErrorResponse } from './ImportContactInvalidCustomAttributeErrorResponse';
import type { ImportContactNotFoundErrorResponse } from './ImportContactNotFoundErrorResponse';
import type { ImportContactUnknownErrorResponse } from './ImportContactUnknownErrorResponse';
export type ImportContactsResponse = {
    import_id?: string;
    id: Array<number>;
    object?: string;
    imported?: boolean;
    data?: Array<ContactFullResponse>;
    errors?: Array<(ImportContactNotFoundErrorResponse | ImportContactInvalidCustomAttributeErrorResponse | ImportContactUnknownErrorResponse)>;
};

