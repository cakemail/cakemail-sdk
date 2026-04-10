/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { api__services__webhooks__schemas__Webhook } from './api__services__webhooks__schemas__Webhook';
import type { SignatureInfo } from './SignatureInfo';
export type WebhookResponse = {
    /**
     * Unique identifier for the webhook
     */
    id: string;
    /**
     * Webhook signature configuration
     */
    signature: SignatureInfo;
    /**
     * Webhook details
     */
    data: api__services__webhooks__schemas__Webhook;
};

