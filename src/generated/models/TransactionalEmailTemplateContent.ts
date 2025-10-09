/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContentType } from './ContentType';
export type TransactionalEmailTemplateContent = {
    type: ContentType;
    subject: string;
    json?: Record<string, any>;
    html?: string;
};

