/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { FormContentResponse } from './FormContentResponse';
import type { FormRedirectionsResponse } from './FormRedirectionsResponse';
import type { FormStatus } from './FormStatus';
import type { FormUrlsResponse } from './FormUrlsResponse';
import type { Languages } from './Languages';
export type FormFullResponse = {
    /**
     * Unique identifier for the form
     */
    id: string;
    /**
     * Name of the form
     */
    name: string;
    /**
     * Current status of the form
     */
    status: FormStatus;
    /**
     * HTML content of the form
     */
    content: FormContentResponse;
    /**
     * Language of the form
     */
    language: Languages;
    /**
     * Unix timestamp when the form was created
     */
    created_on?: number;
    /**
     * Unix timestamp when the form was last updated
     */
    last_updated_on?: number;
    /**
     * URLs for the form
     */
    url: FormUrlsResponse;
    /**
     * @deprecated
     */
    thumbnail?: string;
    /**
     * URL of the form thumbnail image
     */
    thumbnail_url?: string;
    /**
     * Redirect URLs after form actions
     */
    redirections: FormRedirectionsResponse;
    /**
     * ID of the contact list linked to the form
     */
    list_id?: number;
    /**
     * Whether double opt-in is enabled
     */
    double_opt_in?: boolean;
};

