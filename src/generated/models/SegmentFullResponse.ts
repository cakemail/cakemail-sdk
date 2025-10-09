/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type SegmentFullResponse = {
    /**
     * Segment id
     */
    id: number;
    /**
     * Segment name
     */
    name: string;
    /**
     * SQL-like expression
     */
    query?: string;
    /**
     * FIQL expression
     */
    fiql?: string;
    /**
     * JSON expression
     */
    json?: Record<string, any>;
    /**
     * Number of campaigns using this Segment
     */
    campaigns_count: number;
    /**
     * Last used date (Unix time)
     */
    last_used: number;
    /**
     * Creation date (Unix time)
     */
    created_on: number;
};

