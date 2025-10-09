/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EnhancedFormResponse } from './EnhancedFormResponse';
import type { FormFullResponse } from './FormFullResponse';
export type UnifiedPatchFormResponse = {
    id: string;
    object?: string;
    updated?: boolean;
    data: (FormFullResponse | EnhancedFormResponse);
};

