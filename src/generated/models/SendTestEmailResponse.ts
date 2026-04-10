/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TestEmailType } from './TestEmailType';
export type SendTestEmailResponse = {
    /**
     * Recipient email address
     */
    email: string;
    /**
     * Type of test email sent
     */
    type: TestEmailType;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the test email was sent
     */
    sent?: boolean;
};

