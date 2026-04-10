/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type TokenResponse = {
    /**
     * Bearer token for authenticating API requests
     */
    access_token: string;
    /**
     * Token type, always "bearer"
     */
    token_type: string;
    /**
     * Token lifetime in seconds
     */
    expires_in: number;
    /**
     * Token used to obtain a new access token when the current one expires
     */
    refresh_token: string;
    /**
     * Set of account IDs the authenticated user has access to
     */
    accounts: Array<number>;
};

