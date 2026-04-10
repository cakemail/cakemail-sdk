/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { MFAType } from './MFAType';
export type NewTOTPMFAResponse = {
    /**
     * MFA method id
     */
    id: string;
    /**
     * MFA type
     */
    type?: MFAType;
    /**
     * MFA method description
     */
    description?: string;
    /**
     * A base64 encoded inline image of a QR code
     */
    qr_code: string;
    /**
     * A secret key
     */
    secret: string;
};

