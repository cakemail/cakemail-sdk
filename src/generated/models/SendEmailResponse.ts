/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TransactionalEmailResponse } from './TransactionalEmailResponse';
export type SendEmailResponse = {
    /**
     * Recipient email address
     */
    email: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the email was sent
     */
    sent?: boolean;
    /**
     * Sent email details
     */
    data: TransactionalEmailResponse;
};

