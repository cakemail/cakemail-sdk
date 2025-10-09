/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Languages } from './Languages';
export type SenderFullResponse = {
    id: string;
    name: string;
    email: string;
    confirmed: boolean;
    confirmed_on?: number;
    language?: Languages;
    last_confirmation_sent_on?: number;
};

