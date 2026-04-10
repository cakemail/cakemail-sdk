/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EnhancedFormResponse } from './EnhancedFormResponse';
import type { FormFullResponse } from './FormFullResponse';
export type UnifiedCreateFormResponse = {
    /**
     * ID of the created form
     */
    id: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the form was created
     */
    created?: boolean;
    /**
     * Created form details
     */
    data: (FormFullResponse | EnhancedFormResponse);
};

