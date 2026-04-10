/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type CampaignBlueprintSummaryResponse = {
    /**
     * Unique identifier of the blueprint
     */
    id: number;
    /**
     * Name of the blueprint
     */
    name: string;
    /**
     * Description of the blueprint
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
     * Tags associated with the blueprint
     */
    tags?: Array<string>;
    /**
     * Thumbnail URL (deprecated)
     * @deprecated
     */
    thumbnail?: string;
    /**
     * URL to the blueprint thumbnail image
     */
    thumbnail_url?: string;
};

