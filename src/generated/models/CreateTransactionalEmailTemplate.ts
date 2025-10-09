/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CreateTransactionalEmailFromTemplate } from './CreateTransactionalEmailFromTemplate';
import type { CreateTransactionalEmailTemplateContent } from './CreateTransactionalEmailTemplateContent';
import type { Sender } from './Sender';
import type { TransactionalEmailTemplateTracking } from './TransactionalEmailTemplateTracking';
export type CreateTransactionalEmailTemplate = {
    name: string;
    sender: Sender;
    reply_to?: string;
    cc?: Array<string>;
    content: (CreateTransactionalEmailTemplateContent | CreateTransactionalEmailFromTemplate);
    tracking?: TransactionalEmailTemplateTracking;
};

