/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SignatureHashFunction } from './SignatureHashFunction';
export type SignatureInfo = {
    /**
     * Signing key for webhook verification
     */
    key?: string;
    /**
     * Hash function used for signing
     */
    hash_function: SignatureHashFunction;
};

