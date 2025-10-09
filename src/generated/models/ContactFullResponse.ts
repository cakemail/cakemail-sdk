/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CustomAttributesDataResponse } from './CustomAttributesDataResponse';
export type ContactFullResponse = {
    id: number;
    email: string;
    status: string;
    subscribed_on: number;
    last_bounce_type: string;
    bounces_count: number;
    custom_attributes: Array<CustomAttributesDataResponse>;
    tags?: Array<string>;
    interests?: Array<string>;
};

