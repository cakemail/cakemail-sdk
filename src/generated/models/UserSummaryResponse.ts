/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type UserSummaryResponse = {
    /**
     * Unique user identifier
     */
    id: string;
    /**
     * User email address
     */
    email: string;
    /**
     * User status: active, suspended, or pending
     */
    status?: string;
    /**
     * First name
     */
    first_name?: string;
    /**
     * Last name
     */
    last_name?: string;
    /**
     * Last login or activity timestamp (Unix epoch)
     */
    last_activity_on?: number;
    /**
     * Account creation timestamp (Unix epoch)
     */
    created_on?: number;
    /**
     * Expiration timestamp for pending users (Unix epoch)
     */
    expires_on?: number;
};

