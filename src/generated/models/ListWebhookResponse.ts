/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListWebhookAction } from './ListWebhookAction';
export type ListWebhookResponse = {
    /**
     * Webhook endpoint URL
     */
    url?: string;
    /**
     * Events that trigger the webhook
     */
    actions?: Array<ListWebhookAction>;
};

