/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SegmentFullResponse } from './SegmentFullResponse';
export type PatchSegmentResponse = {
    /**
     * Segment id
     */
    id: number;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the segment was updated
     */
    updated?: boolean;
    /**
     * Updated segment details
     */
    data: SegmentFullResponse;
};

