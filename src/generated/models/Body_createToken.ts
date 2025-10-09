/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { PasswordGrantType } from './PasswordGrantType';
export type Body_createToken = {
    grant_type?: PasswordGrantType;
    username?: string;
    password?: string;
    account_id?: number;
    /**
     * A comma separated list of scopes.
     */
    scopes?: string;
    expiration_seconds?: number;
    refresh_token?: string;
};

