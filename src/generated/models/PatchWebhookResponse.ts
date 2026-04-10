/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { api__services__webhooks__schemas__Webhook } from './api__services__webhooks__schemas__Webhook';
export type PatchWebhookResponse = {
    /**
     * Unique identifier for the webhook
     */
    id: string;
    /**
     * Patched webhook details
     */
    data: api__services__webhooks__schemas__Webhook;
    object?: string;
    patched?: boolean;
};

