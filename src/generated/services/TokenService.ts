/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { APIVersion } from '../models/APIVersion';
import type { Body_createToken } from '../models/Body_createToken';
import type { Body_refreshToken } from '../models/Body_refreshToken';
import type { ChallengeResponse } from '../models/ChallengeResponse';
import type { ChallengeResponseRequest } from '../models/ChallengeResponseRequest';
import type { TokenResponse } from '../models/TokenResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class TokenService {
    /**
     * @deprecated
     * Refresh a token
     * This endpoint is deprecated.  Please see the "Create or Refresh a Token" endpoint instead.
     * @returns TokenResponse Successful Response
     * @throws ApiError
     */
    public static refreshToken({
        formData,
        version,
    }: {
        formData: Body_refreshToken,
        version?: APIVersion,
    }): CancelablePromise<TokenResponse> {
        return __request(OpenAPI, {
            method: 'PUT',
            url: '/token',
            query: {
                'version': version,
            },
            formData: formData,
            mediaType: 'application/x-www-form-urlencoded',
            errors: {
                400: `Bad Request`,
                401: `Unauthorized`,
                403: `Forbidden`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Create or Refresh a token
     * **Authentication**
     *
     * The API uses OAuth 2.0 Resource Owner Password Credentials Grant to authenticate
     * users. This grant type is suitable for clients that have direct access to the
     * user's credentials. The client sends the user's credentials to the server and
     * receives an access token and a refresh token in return.
     *
     * _Access and Refresh tokens are sensitive data and must be stored securely._
     *
     * **Creating a token**
     *
     * When the `grant_type` is set to `password`, the endpoint will authenticate the
     * user using the provided username and password. If the user is authenticated
     * successfully, the endpoint will generate an access token and a refresh token.
     *
     * The access token is used to authenticate requests to other endpoints, while the
     * refresh token is used to obtain a new access token when the current one expires.
     *
     * The refresh token is a long-lived token that can be used to obtain a new access
     * token when the current one expires. Refresh tokens cannot be used as access
     * tokens.
     *
     * **Multi-Factor Authentication**
     *
     * If the user account is protected by multi-factor authentication (MFA), the
     * endpoint will respond with a `401 Unauthorized` status and include a `challenge`
     * field in the response body. This field contains a unique identifier. To complete
     * the token creation, the client must complete the challenge by sending a request
     * to the `/token/challenge` endpoint.
     *
     * **Refreshing a token**
     *
     * When the `grant_type` is set to `refresh_token`, the endpoint will refresh the
     * access token using the provided refresh token.
     * @returns any Successful Response
     * @throws ApiError
     */
    public static createToken({
        version,
        formData,
    }: {
        version?: APIVersion,
        formData?: Body_createToken,
    }): CancelablePromise<(TokenResponse | ChallengeResponse)> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/token',
            query: {
                'version': version,
            },
            formData: formData,
            mediaType: 'application/x-www-form-urlencoded',
            errors: {
                400: `Bad Request`,
                401: `Unauthorized`,
                403: `Forbidden`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Complete a Multi-Factor Authentication challenge
     * This endpoint serves to complete the MFA (multi-factor authentication)
     * challenge and return an access and refresh token pair. The complete login
     * sequence for an MFA-enabled user is as follows:
     *
     * 1. The client sends a POST request to `/token` with the `username` and
     * `password` in the request body.
     * 2. The API returns a `challenge` in the response body.
     * 3. The client sends a POST request to `/token/challenge` with the
     * `challenge` and `code` in the request body.
     * 4. The API returns an `access_token` and `refresh_token` in the response
     * body.
     *
     * **Access and Refresh tokens should be treated as sensitive data and should
     * be stored securely.**
     * @returns TokenResponse Successful Response
     * @throws ApiError
     */
    public static createTokenFromChallenge({
        requestBody,
    }: {
        requestBody: ChallengeResponseRequest,
    }): CancelablePromise<TokenResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/token/challenge',
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                401: `Unauthorized`,
                403: `Forbidden`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
}
