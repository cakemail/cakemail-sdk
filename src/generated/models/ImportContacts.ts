/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactStatus } from './ContactStatus';
import type { ImportContactData } from './ImportContactData';
export type ImportContacts = {
    import_to?: ContactStatus;
    contacts: Array<ImportContactData>;
    resubscribe?: boolean;
    /**
     * Tags are removed if omitted.
     */
    remove_tags?: boolean;
    /**
     * Interests are removed if omitted.
     */
    remove_interests?: boolean;
};

