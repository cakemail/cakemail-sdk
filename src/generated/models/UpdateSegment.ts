/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type UpdateSegment = {
    /**
     * SQL-like expression (use one of query, fiql and json)
     */
    query?: string;
    /**
     * FIQL expression (use one of query, fiql and json)
     */
    fiql?: string;
    /**
     * JSON expression (use one of query, fiql and json)
     */
    json?: Record<string, any>;
    /**
     * Segment Name
     */
    name?: string;
};

