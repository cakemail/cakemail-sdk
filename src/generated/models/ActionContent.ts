/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContentType } from './ContentType';
import type { Encoding } from './Encoding';
import type { TemplateId } from './TemplateId';
export type ActionContent = {
    /**
     * Email subject line
     */
    subject?: string;
    /**
     * HTML content of the email
     */
    html?: string;
    /**
     * Plain text content of the email
     */
    text?: string;
    /**
     * JSON content of the email (BEE editor format)
     */
    json?: Record<string, any>;
    /**
     * Content type of the email
     */
    type?: ContentType;
    /**
     * Character encoding of the email content
     */
    encoding?: Encoding;
    /**
     * Template to use for the campaign content
     */
    template?: TemplateId;
};

