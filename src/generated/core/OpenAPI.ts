/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ApiRequestOptions } from './ApiRequestOptions';
import type { TokenManager } from '../../auth/token-manager';

type Resolver<T> = (options: ApiRequestOptions) => Promise<T>;
type Headers = Record<string, string>;

export type OpenAPIConfig = {
    BASE: string;
    VERSION: string;
    WITH_CREDENTIALS: boolean;
    CREDENTIALS: 'include' | 'omit' | 'same-origin';
    TOKEN?: string | Resolver<string> | undefined;
    USERNAME?: string | Resolver<string> | undefined;
    PASSWORD?: string | Resolver<string> | undefined;
    HEADERS?: Headers | Resolver<Headers> | undefined;
    ENCODE_PATH?: ((path: string) => string) | undefined;
    // Custom: TokenManager integration
    TOKEN_MANAGER?: TokenManager;
};

export const OpenAPI: OpenAPIConfig = {
    BASE: 'https://api.cakemail.dev',
    VERSION: '1.18.25',
    WITH_CREDENTIALS: false,
    CREDENTIALS: 'include',
    TOKEN: undefined,
    USERNAME: undefined,
    PASSWORD: undefined,
    HEADERS: undefined,
    ENCODE_PATH: undefined,
    TOKEN_MANAGER: undefined,
};

/**
 * Configure OpenAPI to use TokenManager for authentication
 * This is called by CakemailClient to inject the TokenManager
 */
export function configureOpenAPI(tokenManager: TokenManager, baseURL?: string): void {
    OpenAPI.TOKEN_MANAGER = tokenManager;
    if (baseURL) {
        OpenAPI.BASE = baseURL;
    }
    // Set TOKEN to a resolver function that uses TokenManager
    OpenAPI.TOKEN = async () => {
        if (!OpenAPI.TOKEN_MANAGER) {
            throw new Error('TokenManager not configured. Please initialize CakemailClient first.');
        }
        return OpenAPI.TOKEN_MANAGER.getValidToken();
    };
}
