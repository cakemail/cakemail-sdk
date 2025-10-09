/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EnhancedFormContent } from './EnhancedFormContent';
import type { FormBranding } from './FormBranding';
import type { FormUser } from './FormUser';
import type { Recaptcha } from './Recaptcha';
export type EnhancedFormResponse = {
    /**
     * Unique identifier for the subscription form endpoint
     */
    id: string;
    /**
     * List ID
     */
    list_id?: number;
    /**
     * Whether the subscription form is enabled
     */
    enabled?: boolean;
    /**
     * Name of the subscription form
     */
    name?: string;
    /**
     * URL to redirect to after form submission
     */
    post_redirect_url?: string;
    /**
     * Whether to use double opt-in
     */
    double_opt_in?: boolean;
    /**
     * URL to redirect to after double opt-in
     */
    double_opt_in_redirect_url?: string;
    /**
     * URL to render the public published content of the form
     */
    published_url?: string;
    /**
     * URL to submit the form to
     */
    submission_url?: string;
    /**
     * Whether to process the form asynchronously
     */
    async_processing?: boolean;
    /**
     * Branding type - either 'smart' or 'basic'
     */
    branding?: FormBranding;
    /**
     * Date and time the form was created
     */
    created_on?: number;
    /**
     * Date and time the form was last updated
     */
    updated_on?: number;
    /**
     * Date and time the form was published
     */
    published_on?: number;
    /**
     * User who last edited the form
     */
    edited_by?: FormUser;
    /**
     * Thumbnail URL
     */
    thumbnail_url?: string;
    /**
     * reCaptcha
     */
    recaptcha?: Recaptcha;
    /**
     * Description of the subscription form
     */
    description?: string;
    /**
     * Tags of the subscription form
     */
    tags?: Array<string>;
    /**
     * Content of the form
     */
    content?: EnhancedFormContent;
};

