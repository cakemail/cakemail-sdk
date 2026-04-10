/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SegmentFullResponse } from './SegmentFullResponse';
export type CreateSegmentResponse = {
    /**
     * Segment id
     */
    id: number;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the segment was created
     */
    created?: boolean;
    /**
     * Created segment details
     */
    data: SegmentFullResponse;
};

