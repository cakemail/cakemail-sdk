/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TemplateFullResponse } from './TemplateFullResponse';
export type PatchTemplateResponse = {
    /**
     * ID of the updated template
     */
    id: number;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the template was updated
     */
    updated?: boolean;
    /**
     * Updated template details
     */
    data: TemplateFullResponse;
};

