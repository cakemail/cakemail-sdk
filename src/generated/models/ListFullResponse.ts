/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListPagesResponse } from './ListPagesResponse';
import type { ListRedirectionsResponse } from './ListRedirectionsResponse';
import type { ListSenderResponse } from './ListSenderResponse';
import type { ListWebhookResponse } from './ListWebhookResponse';
export type ListFullResponse = {
    id: number;
    name: string;
    status: string;
    policy_accepted?: boolean;
    language: string;
    created_on: number;
    default_sender: ListSenderResponse;
    redirections: ListRedirectionsResponse;
    pages: ListPagesResponse;
    webhook: ListWebhookResponse;
};

