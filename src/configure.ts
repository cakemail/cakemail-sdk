// ABOUTME: Configures the generated OpenAPI services with auth and base URL.
// ABOUTME: Bridges the hand-written TokenManager with the generated code.

import { OpenAPI } from './generated';
import type { TokenManager } from './auth/token-manager';

export function configureOpenAPI(tokenManager: TokenManager, baseURL: string): void {
  OpenAPI.BASE = baseURL;
  OpenAPI.TOKEN = async () => {
    const token = await tokenManager.getValidToken();
    return token;
  };
}
