/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SenderInfo } from './SenderInfo';
import type { TransactionalEmailTemplateContent } from './TransactionalEmailTemplateContent';
export type TransactionalEmailTemplateFullResponse = {
    id: number;
    name: string;
    status: string;
    created_on: number;
    updated_on?: number;
    cc?: Array<string>;
    reply_to?: string;
    sender: SenderInfo;
    content: TransactionalEmailTemplateContent;
    thumbnail_url: string;
};

