/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Languages } from './Languages';
export type SenderFullResponse = {
    /**
     * Unique identifier for the sender
     */
    id: string;
    /**
     * Display name of the sender
     */
    name: string;
    /**
     * Email address of the sender
     */
    email: string;
    /**
     * Whether the sender email is confirmed
     */
    confirmed: boolean;
    /**
     * Timestamp when the sender was confirmed
     */
    confirmed_on?: number;
    /**
     * Language for confirmation emails
     */
    language?: Languages;
    /**
     * Timestamp of the last confirmation email sent
     */
    last_confirmation_sent_on?: number;
};

