/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Encoding } from './Encoding';
import type { TemplateCustomAttributes } from './TemplateCustomAttributes';
import type { TemplateInfo } from './TemplateInfo';
export type EmailContent = {
    subject: string;
    html?: string;
    text?: string;
    template?: TemplateInfo;
    encoding?: Encoding;
    custom_attributes?: Array<TemplateCustomAttributes>;
};

