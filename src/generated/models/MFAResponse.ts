/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { MFAType } from './MFAType';
export type MFAResponse = {
    /**
     * MFA method id
     */
    id: string;
    /**
     * MFA type
     */
    type: MFAType;
    /**
     * MFA method description
     */
    description?: string;
};

