/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Languages } from './Languages';
export type Body_submitForm = {
    email: string;
    language?: Languages;
    'g-recaptcha-response'?: string;
    interests?: Record<string, any>;
    tags?: Record<string, any>;
    custom_attributes?: Record<string, any>;
};

