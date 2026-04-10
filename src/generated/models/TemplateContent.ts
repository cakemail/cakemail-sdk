/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TemplateTypeEnum } from './TemplateTypeEnum';
export type TemplateContent = {
    /**
     * Template content type (html, text, or bee)
     */
    type: TemplateTypeEnum;
    /**
     * Default email subject line for the template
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
     * JSON content of the template (BEE editor format)
     */
    json?: Record<string, any>;
};

