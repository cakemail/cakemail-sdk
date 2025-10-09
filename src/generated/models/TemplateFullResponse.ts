/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TemplateContentResponse } from './TemplateContentResponse';
import type { TemplateSharing } from './TemplateSharing';
export type TemplateFullResponse = {
    id: number;
    name: string;
    description?: string;
    created_on: number;
    updated_on: number;
    tags?: Array<string>;
    is_owner?: boolean;
    sharing?: TemplateSharing;
    /**
     * @deprecated
     */
    thumbnail?: string;
    thumbnail_url?: string;
    content: TemplateContentResponse;
};

