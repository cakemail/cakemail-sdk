/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EnhancedFormResponse } from './EnhancedFormResponse';
export type DisableFormResponse = {
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the form is enabled
     */
    enabled?: boolean;
    /**
     * Disabled form details
     */
    data: EnhancedFormResponse;
};

