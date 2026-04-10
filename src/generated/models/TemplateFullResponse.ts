/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TemplateContentResponse } from './TemplateContentResponse';
import type { TemplateSharing } from './TemplateSharing';
export type TemplateFullResponse = {
    /**
     * Unique identifier of the template
     */
    id: number;
    /**
     * Name of the template
     */
    name: string;
    /**
     * Description of the template
     */
    description?: string;
    /**
     * Creation timestamp as Unix epoch
     */
    created_on: number;
    /**
     * Last update timestamp as Unix epoch
     */
    updated_on: number;
    /**
     * Tags associated with the template
     */
    tags?: Array<string>;
    /**
     * Whether the current user owns the template
     */
    is_owner?: boolean;
    /**
     * Sharing configuration for the template
     */
    sharing?: TemplateSharing;
    /**
     * Thumbnail URL (deprecated)
     * @deprecated
     */
    thumbnail?: string;
    /**
     * URL to the template thumbnail image
     */
    thumbnail_url?: string;
    /**
     * Template content
     */
    content: TemplateContentResponse;
};

