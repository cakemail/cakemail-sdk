/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Languages } from './Languages';
import type { PasswordStrengthRequirement } from './PasswordStrengthRequirement';
export type User = {
    /**
     * First name
     */
    first_name: string;
    /**
     * Last name
     */
    last_name: string;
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
    /**
     * Password (only when creating confirmed users with skip_verification permission)
     */
    password?: string;
    /**
     * Email address, used as the login username
     */
    email: string;
    /**
     * Minimum entropy requirement for the password
     */
    password_strength_requirement?: PasswordStrengthRequirement;
};

