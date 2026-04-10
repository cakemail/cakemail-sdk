/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CustomAttribute } from './CustomAttribute';
export type PatchContact = {
    /**
     * Contact's email address
     */
    email?: string;
    /**
     * Custom attributes to set on the contact
     */
    custom_attributes?: Array<CustomAttribute>;
    /**
     * Interests to assign to the contact
     */
    interests?: Array<string>;
    /**
     * Tags to assign to the contact
     */
    tags?: Array<string>;
};

