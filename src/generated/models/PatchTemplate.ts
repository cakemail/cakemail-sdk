/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { PatchTemplateContent } from './PatchTemplateContent';
export type PatchTemplate = {
    /**
     * Name of the template
     */
    name?: string;
    /**
     * Description of the template
     */
    description?: string;
    /**
     * Content of the template
     */
    content?: PatchTemplateContent;
    /**
     * Tags to categorize the template
     */
    tags?: Array<string>;
};

