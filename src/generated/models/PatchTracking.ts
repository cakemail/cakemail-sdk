/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type PatchTracking = {
    /**
     * Enable the tracking of opens (only available for the HTML version)
     */
    opens?: boolean;
    /**
     * Enable the tracking of link clicks in the HTML version
     */
    clicks_html?: boolean;
    /**
     * Enable the tracking of link clicks in the text version
     */
    clicks_text?: boolean;
    /**
     * Append additional tracking parameters on all link (should be URL encoded)
     */
    additional_params?: string;
};

