/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TemplateContent } from './TemplateContent';
export type TemplateCreate = {
    /**
     * Name of the template
     */
    name: string;
    /**
     * Description of the template
     */
    description?: string;
    /**
     * Content of the template
     */
    content: TemplateContent;
    /**
     * Tags to categorize the template
     */
    tags?: Array<string>;
};

