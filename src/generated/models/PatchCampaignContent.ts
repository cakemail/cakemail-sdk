/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContentType } from './ContentType';
import type { Encoding } from './Encoding';
export type PatchCampaignContent = {
    subject?: string;
    html?: string;
    text?: string;
    json?: Record<string, any>;
    type?: ContentType;
    encoding?: Encoding;
    default_unsubscribe_link?: boolean;
};

