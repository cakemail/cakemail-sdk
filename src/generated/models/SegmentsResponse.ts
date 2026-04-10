/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Pagination } from './Pagination';
import type { SegmentFullResponse } from './SegmentFullResponse';
export type SegmentsResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of segments
     */
    data: Array<SegmentFullResponse>;
};

