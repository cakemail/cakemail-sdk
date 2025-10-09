/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContentTypeResponse } from './ContentTypeResponse';
import type { EncodingResponse } from './EncodingResponse';
export type CampaignContentResponse = {
    subject?: string;
    html?: string;
    text?: string;
    json?: Record<string, any>;
    type?: ContentTypeResponse;
    hash?: string;
    last_updated_on?: number;
    encoding?: EncodingResponse;
    default_unsubscribe_link?: boolean;
    social_bar?: boolean;
    footer?: string;
};

