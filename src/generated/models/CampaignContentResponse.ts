/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContentTypeResponse } from './ContentTypeResponse';
import type { EncodingResponse } from './EncodingResponse';
export type CampaignContentResponse = {
    /**
     * Email subject line
     */
    subject?: string;
    /**
     * HTML content of the email
     */
    html?: string;
    /**
     * Plain text content of the email
     */
    text?: string;
    /**
     * JSON representation of the email content
     */
    json?: Record<string, any>;
    /**
     * Content type (HTML, text, or both)
     */
    type?: ContentTypeResponse;
    /**
     * Content hash for change detection
     */
    hash?: string;
    /**
     * Last content update timestamp (Unix epoch)
     */
    last_updated_on?: number;
    /**
     * Character encoding of the content
     */
    encoding?: EncodingResponse;
    /**
     * Whether the default unsubscribe link is included
     */
    default_unsubscribe_link?: boolean;
    /**
     * Whether the social sharing bar is included
     */
    social_bar?: boolean;
    /**
     * Email footer content
     */
    footer?: string;
};

