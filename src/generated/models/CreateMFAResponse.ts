/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { NewTOTPMFAResponse } from './NewTOTPMFAResponse';
export type CreateMFAResponse = {
    /**
     * MFA method id
     */
    id: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the MFA method was created
     */
    created?: boolean;
    /**
     * Created MFA method details
     */
    data: NewTOTPMFAResponse;
};

