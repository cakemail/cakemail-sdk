/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Languages } from './Languages';
import type { PasswordStrengthRequirement } from './PasswordStrengthRequirement';
export type AccountOwnerUser = {
    first_name: string;
    last_name: string;
    title?: string;
    office_phone?: string;
    mobile_phone?: string;
    language?: Languages;
    /**
     * Based on tz database
     */
    timezone?: string;
    password?: string;
    email: string;
    password_strength_requirement?: PasswordStrengthRequirement;
};

