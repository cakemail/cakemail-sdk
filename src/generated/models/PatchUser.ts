/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ChangePassword } from './ChangePassword';
import type { Languages } from './Languages';
export type PatchUser = {
    first_name?: string;
    last_name?: string;
    title?: string;
    office_phone?: string;
    mobile_phone?: string;
    language?: Languages;
    /**
     * Based on tz database
     */
    timezone?: string;
    password?: ChangePassword;
};

