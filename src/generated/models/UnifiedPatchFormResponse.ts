/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EnhancedFormResponse } from './EnhancedFormResponse';
import type { FormFullResponse } from './FormFullResponse';
export type UnifiedPatchFormResponse = {
    /**
     * ID of the updated form
     */
    id: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the form was updated
     */
    updated?: boolean;
    /**
     * Updated form details
     */
    data: (FormFullResponse | EnhancedFormResponse);
};

