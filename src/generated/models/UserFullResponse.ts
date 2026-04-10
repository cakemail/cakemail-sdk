/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Languages } from './Languages';
export type UserFullResponse = {
    /**
     * Unique user identifier
     */
    id: string;
    /**
     * User email address, used as the login username
     */
    email: string;
    /**
     * User status: active, suspended, or pending
     */
    status: string;
    /**
     * Account creation timestamp (Unix epoch)
     */
    created_on?: number;
    /**
     * Last login or activity timestamp (Unix epoch)
     */
    last_activity_on?: number;
    /**
     * Expiration timestamp for pending users (Unix epoch)
     */
    expires_on?: number;
    /**
     * First name
     */
    first_name?: string;
    /**
     * Last name
     */
    last_name?: string;
    /**
     * Job title
     */
    title?: string;
    /**
     * Preferred language (e.g. en_US, fr_FR)
     */
    language?: Languages;
    /**
     * IANA timezone (e.g. America/Montreal)
     */
    timezone?: string;
    /**
     * Office phone number
     */
    office_phone?: string;
    /**
     * Mobile phone number
     */
    mobile_phone?: string;
};

