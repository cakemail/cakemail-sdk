/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Sender } from './Sender';
import type { TransactionalEmailTemplateTracking } from './TransactionalEmailTemplateTracking';
import type { UpdateTransactionalEmailFromTemplate } from './UpdateTransactionalEmailFromTemplate';
import type { UpdateTransactionalEmailTemplateTemplateContent } from './UpdateTransactionalEmailTemplateTemplateContent';
export type UpdateTransactionalEmailTemplate = {
    name?: string;
    sender?: Sender;
    reply_to?: string;
    cc?: Array<string>;
    content?: (UpdateTransactionalEmailTemplateTemplateContent | UpdateTransactionalEmailFromTemplate);
    tracking?: TransactionalEmailTemplateTracking;
};

