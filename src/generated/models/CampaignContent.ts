/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CampaignBlueprintId } from './CampaignBlueprintId';
import type { ContentType } from './ContentType';
import type { Encoding } from './Encoding';
import type { TemplateId } from './TemplateId';
export type CampaignContent = {
    subject?: string;
    html?: string;
    text?: string;
    json?: Record<string, any>;
    type?: ContentType;
    encoding?: Encoding;
    template?: TemplateId;
    blueprint?: CampaignBlueprintId;
    default_unsubscribe_link?: boolean;
};

