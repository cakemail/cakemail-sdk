/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { PasswordStrengthRequirement } from './PasswordStrengthRequirement';
export type ChangePassword = {
    current?: string;
    new: string;
    password_strength_requirement?: PasswordStrengthRequirement;
};

