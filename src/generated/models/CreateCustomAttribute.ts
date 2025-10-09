/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CustomAttributeType } from './CustomAttributeType';
export type CreateCustomAttribute = {
    /**
     * Cannot be one of the reserved terms: id, email, status, registered, bounce_type, bounce_count, tags, _tags
     */
    name: string;
    type: CustomAttributeType;
};

