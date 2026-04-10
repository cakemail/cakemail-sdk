/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SubmittedEmailResponse } from './SubmittedEmailResponse';
export type SubmitEmailResponse = {
    /**
     * Recipient email address
     */
    email: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the email was submitted
     */
    submitted?: boolean;
    /**
     * Submitted email details
     */
    data: SubmittedEmailResponse;
};

