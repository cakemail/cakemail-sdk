/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TemplateSharingSummaryResponse } from './TemplateSharingSummaryResponse';
export type TemplateSummaryResponse = {
    id: number;
    name: string;
    description?: string;
    created_on: number;
    updated_on: number;
    tags?: Array<string>;
    is_owner?: boolean;
    sharing?: TemplateSharingSummaryResponse;
    /**
     * @deprecated
     */
    thumbnail?: string;
    thumbnail_url?: string;
};

