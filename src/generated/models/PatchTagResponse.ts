/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TagFullResponse } from './TagFullResponse';
export type PatchTagResponse = {
    /**
     * Tag value
     */
    tag: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the tag was updated
     */
    updated?: boolean;
    /**
     * Updated tag details
     */
    data: TagFullResponse;
};

