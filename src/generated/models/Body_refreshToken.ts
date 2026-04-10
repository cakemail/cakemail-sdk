/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { RefreshGrantType } from './RefreshGrantType';
export type Body_refreshToken = {
    grant_type?: RefreshGrantType;
    refresh_token: string;
    expiration_seconds?: number;
};

