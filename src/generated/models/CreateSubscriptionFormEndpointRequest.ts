/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type CreateSubscriptionFormEndpointRequest = {
    /**
     * domain name hosting the form
     */
    domain?: string;
    /**
     * Name of the form
     */
    name?: string;
    /**
     * Whether to use double opt in
     */
    double_opt_in?: boolean;
    /**
     * Google reCaptcha secret key
     */
    secret?: string;
    /**
     * Instead of the usual API reply, redirect to this URL when submitting the form.
     */
    post_redirect_url?: string;
    /**
     * Redirect to this URL after the double opt in callback.
     */
    double_opt_in_redirect_url?: string;
    /**
     * Whether to process the form submission asynchronously.
     */
    async_processing?: boolean;
};

