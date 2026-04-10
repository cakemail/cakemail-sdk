/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CustomAttributeResp } from './CustomAttributeResp';
import type { SubmitEmailType } from './SubmitEmailType';
export type EmailContentResponse = {
    /**
     * Email subject line
     */
    subject?: string;
    /**
     * ID of the template used for the email
     */
    template_id?: number;
    /**
     * Custom attributes for merge tags
     */
    custom_attributes?: Array<CustomAttributeResp>;
    /**
     * Content type of the email
     */
    type?: SubmitEmailType;
};

