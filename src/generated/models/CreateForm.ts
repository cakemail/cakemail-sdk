/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { FormContent } from './FormContent';
import type { FormRedirections } from './FormRedirections';
import type { FormStatus } from './FormStatus';
import type { Languages } from './Languages';
export type CreateForm = {
    /**
     * Name of the form
     */
    name: string;
    /**
     * Publication status of the form
     */
    status?: FormStatus;
    /**
     * HTML content of the form
     */
    content: FormContent;
    /**
     * Post-action redirect URLs
     */
    redirections?: FormRedirections;
    /**
     * ID of the contact list to subscribe to
     */
    list_id: number;
    /**
     * Language of the form
     */
    language: Languages;
    /**
     * Whether to use double opt-in
     */
    double_opt_in?: boolean;
    type?: string;
};

