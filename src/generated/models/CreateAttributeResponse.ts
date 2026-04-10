/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CustomAttributeFullResponse } from './CustomAttributeFullResponse';
export type CreateAttributeResponse = {
    /**
     * Name of the created custom attribute
     */
    name: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the attribute was created
     */
    created?: boolean;
    /**
     * Created custom attribute details
     */
    data: CustomAttributeFullResponse;
};

