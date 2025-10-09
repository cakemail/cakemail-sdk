/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { api__schemas__requests__lists__Webhook } from './api__schemas__requests__lists__Webhook';
import type { Languages } from './Languages';
import type { Redirections } from './Redirections';
import type { Sender } from './Sender';
export type List = {
    /**
     * List Name
     */
    name: string;
    default_sender: Sender;
    language?: Languages;
    redirections?: Redirections;
    webhook?: api__schemas__requests__lists__Webhook;
};

