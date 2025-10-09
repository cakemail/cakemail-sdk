/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type SubscriptionFormEndpointResponse = {
    /**
     * Unique identifier for the subscription form endpoint
     */
    id: string;
    /**
     * Whether the subscription form is enabled
     */
    enabled: boolean;
    /**
     * Name of the subscription form
     */
    name?: string;
    /**
     * reCaptcha Domain
     */
    domain?: string;
    /**
     * reCaptcha Secret key
     */
    secret?: string;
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
     * URL to submit the form to
     */
    submission_url?: string;
    /**
     * Whether to process the form asynchronously
     */
    async_processing?: boolean;
};

