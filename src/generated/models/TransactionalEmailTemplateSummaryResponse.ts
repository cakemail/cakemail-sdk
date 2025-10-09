/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SenderInfo } from './SenderInfo';
import type { TransactionalEmailTemplateContentSummaryResponse } from './TransactionalEmailTemplateContentSummaryResponse';
export type TransactionalEmailTemplateSummaryResponse = {
    id: number;
    name: string;
    status: string;
    created_on: number;
    sender: SenderInfo;
    content: TransactionalEmailTemplateContentSummaryResponse;
    thumbnail_url: string;
};

