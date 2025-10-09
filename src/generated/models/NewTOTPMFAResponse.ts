/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { MFAType } from './MFAType';
export type NewTOTPMFAResponse = {
    id: string;
    type?: MFAType;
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

