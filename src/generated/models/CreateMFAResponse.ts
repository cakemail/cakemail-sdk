/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { NewTOTPMFAResponse } from './NewTOTPMFAResponse';
export type CreateMFAResponse = {
    id: string;
    object?: string;
    created?: boolean;
    data: NewTOTPMFAResponse;
};

