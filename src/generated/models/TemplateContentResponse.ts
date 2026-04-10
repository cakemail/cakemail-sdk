/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TemplateTypeEnum } from './TemplateTypeEnum';
export type TemplateContentResponse = {
    /**
     * Content type of the template
     */
    type: TemplateTypeEnum;
    /**
     * Email subject line
     */
    subject?: string;
    /**
     * HTML content of the template
     */
    html?: string;
    /**
     * Plain text content of the template
     */
    text?: string;
    /**
     * JSON representation of the template
     */
    json?: Record<string, any>;
};

