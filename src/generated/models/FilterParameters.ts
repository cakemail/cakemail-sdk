/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type FilterParameters = {
    /**
     * Start of the reporting period
     */
    start_time?: (number | string);
    /**
     * End of the reporting period
     */
    end_time?: (number | string);
    /**
     * Time interval for grouping results
     */
    interval?: string;
    /**
     * Data resolution granularity
     */
    resolution?: string;
    iso_time?: boolean;
    /**
     * Timezone for date formatting
     */
    timezone?: string;
    /**
     * Tag filters applied to the query
     */
    tags?: Record<string, any>;
    /**
     * Provider filters applied to the query
     */
    providers?: Record<string, any>;
};

