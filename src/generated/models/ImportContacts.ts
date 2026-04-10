/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactStatus } from './ContactStatus';
import type { ImportContactData } from './ImportContactData';
export type ImportContacts = {
    /**
     * Status to assign to imported contacts
     */
    import_to?: ContactStatus;
    /**
     * Include detailed contact information in the response. When false, returns only ID and email.
     */
    contact_details?: boolean;
    /**
     * List of contacts to import
     */
    contacts: Array<ImportContactData>;
    /**
     * Resubscribe previously unsubscribed contacts
     */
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

