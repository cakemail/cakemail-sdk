/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CustomAttributeResp } from './CustomAttributeResp';
import type { SubmitEmailType } from './SubmitEmailType';
export type EmailContentResponse = {
    subject?: string;
    template_id?: number;
    custom_attributes?: Array<CustomAttributeResp>;
    type?: SubmitEmailType;
};

