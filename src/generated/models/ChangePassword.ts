/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { PasswordStrengthRequirement } from './PasswordStrengthRequirement';
export type ChangePassword = {
    /**
     * Current password (required unless caller has admin override)
     */
    current?: string;
    /**
     * New password (minimum 8 characters)
     */
    new: string;
    password_strength_requirement?: PasswordStrengthRequirement;
};

