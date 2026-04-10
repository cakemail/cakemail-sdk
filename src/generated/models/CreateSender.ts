/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Languages } from './Languages';
export type CreateSender = {
    /**
     * Display name of the sender
     */
    name: string;
    /**
     * Email address of the sender
     */
    email: string;
    /**
     * Language for sender-related communications
     */
    language?: Languages;
};

