/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Languages } from './Languages';
export type UserFullResponse = {
    id: string;
    email: string;
    status: string;
    created_on?: number;
    last_activity_on?: number;
    expires_on?: number;
    first_name?: string;
    last_name?: string;
    title?: string;
    language?: Languages;
    timezone?: string;
    office_phone?: string;
    mobile_phone?: string;
};

