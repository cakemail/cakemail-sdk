/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { api__services__webhooks__schemas__Webhook } from './api__services__webhooks__schemas__Webhook';
import type { Pagination } from './Pagination';
export type ListWebhooksResponse = {
    /**
     * Pagination metadata
     */
    pagination: Pagination;
    /**
     * List of webhooks
     */
    data: Array<api__services__webhooks__schemas__Webhook>;
};

