/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Encoding } from './Encoding';
import type { TemplateCustomAttributes } from './TemplateCustomAttributes';
import type { TemplateInfo } from './TemplateInfo';
export type EmailContent = {
    /**
     * Email subject line
     */
    subject: string;
    /**
     * HTML body of the email
     */
    html?: string;
    /**
     * Plain text body of the email
     */
    text?: string;
    /**
     * Template to use for the email content
     */
    template?: TemplateInfo;
    /**
     * Character encoding for HTML or text content
     */
    encoding?: Encoding;
    /**
     * Custom attributes for template personalization
     */
    custom_attributes?: Array<TemplateCustomAttributes>;
};

