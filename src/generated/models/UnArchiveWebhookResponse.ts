/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { api__services__webhooks__schemas__Webhook } from './api__services__webhooks__schemas__Webhook';
export type UnArchiveWebhookResponse = {
    /**
     * Unique identifier for the webhook
     */
    id: string;
    /**
     * Unarchived webhook details
     */
    data: api__services__webhooks__schemas__Webhook;
    object?: string;
    archived?: boolean;
};

