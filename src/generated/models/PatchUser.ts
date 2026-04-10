/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ChangePassword } from './ChangePassword';
import type { Languages } from './Languages';
export type PatchUser = {
    first_name?: string;
    last_name?: string;
    /**
     * Job title
     */
    title?: string;
    /**
     * Office phone number
     */
    office_phone?: string;
    /**
     * Mobile phone number (digits only)
     */
    mobile_phone?: string;
    /**
     * Preferred language (e.g. en_US, fr_FR)
     */
    language?: Languages;
    /**
     * IANA timezone identifier (e.g. America/Montreal)
     */
    timezone?: string;
    password?: ChangePassword;
};

