/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListPagesResponse } from './ListPagesResponse';
import type { ListRedirectionsResponse } from './ListRedirectionsResponse';
import type { ListSenderResponse } from './ListSenderResponse';
import type { ListWebhookResponse } from './ListWebhookResponse';
export type ListFullResponse = {
    /**
     * Unique list identifier
     */
    id: number;
    /**
     * List name
     */
    name: string;
    /**
     * List status: active, archived, or deleted
     */
    status: string;
    /**
     * Whether the anti-spam policy has been accepted
     */
    policy_accepted?: boolean;
    /**
     * Default language for the list (e.g. en_US)
     */
    language: string;
    /**
     * Creation timestamp (Unix epoch)
     */
    created_on: number;
    /**
     * Default sender identity for campaigns
     */
    default_sender: ListSenderResponse;
    /**
     * Redirect URLs after subscription events
     */
    redirections: ListRedirectionsResponse;
    /**
     * Hosted page URLs for subscription management
     */
    pages: ListPagesResponse;
    /**
     * Webhook configuration for list events
     */
    webhook: ListWebhookResponse;
};

