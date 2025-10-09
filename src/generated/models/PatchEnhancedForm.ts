/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EnhancedFormContent } from './EnhancedFormContent';
import type { FormBranding } from './FormBranding';
import type { Recaptcha } from './Recaptcha';
export type PatchEnhancedForm = {
    /**
     * Description of the form
     */
    description?: string;
    /**
     * Tags of the form
     */
    tags?: Array<string>;
    /**
     * Instead of the usual API reply, redirect to this URL when submitting the form.
     */
    post_redirect_url?: string;
    /**
     * Redirect to this URL after the double opt in callback.
     */
    double_opt_in_redirect_url?: string;
    /**
     * Name of the form
     */
    name?: string;
    /**
     * List ID
     */
    list_id?: number;
    /**
     * Content of the form
     */
    content?: EnhancedFormContent;
    /**
     * Recaptcha configuration
     */
    recaptcha?: Recaptcha;
    /**
     * Branding type - either 'smart' or 'basic'
     */
    branding?: FormBranding;
    /**
     * Whether to use double opt in
     */
    double_opt_in?: boolean;
    /**
     * Whether to process the form submission asynchronously.
     */
    async_processing?: boolean;
};

