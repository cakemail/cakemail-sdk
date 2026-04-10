/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ContactFullResponse } from './ContactFullResponse';
export type UnsubscribeContactResponse = {
    /**
     * Object type
     */
    object?: string;
    /**
     * Subscription status of the contact
     */
    subscribed?: boolean;
    /**
     * Unsubscribed contact details
     */
    data: ContactFullResponse;
};

