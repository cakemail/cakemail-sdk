import axios, { AxiosInstance } from 'axios';
import { CakemailAuthError, CakemailMFARequiredError } from '../errors';

/**
 * Token cache structure
 */
export interface TokenCache {
  accessToken: string;
  refreshToken: string;
  expiresAt: number; // Unix timestamp
  scope: string;
}

/**
 * Token response from OAuth 2.0 endpoint
 */
interface TokenResponse {
  access_token: string;
  refresh_token: string;
  token_type: string;
  expires_in: number;
  scope: string;
}

/**
 * MFA challenge response
 */
interface ChallengeResponse {
  challenge: string;
  message: string;
}

/**
 * Token Manager configuration options
 */
export interface TokenManagerConfig {
  /**
   * Cakemail account email (required if using email/password auth)
   */
  email?: string;

  /**
   * Cakemail account password (required if using email/password auth)
   */
  password?: string;

  /**
   * Pre-existing access token (alternative to email/password)
   */
  accessToken?: string;

  /**
   * Pre-existing refresh token (optional, used with accessToken)
   */
  refreshToken?: string;

  /**
   * Token expiration time in seconds (optional, used with accessToken)
   * Defaults to 3600 (1 hour) if not provided
   */
  expiresIn?: number;

  /**
   * Token scope (optional, used with accessToken)
   * Defaults to 'read write' if not provided
   */
  scope?: string;

  /**
   * API base URL
   */
  baseURL?: string;
}

/**
 * Manages OAuth 2.0 token lifecycle
 */
export class TokenManager {
  private tokenCache: TokenCache | null = null;
  private axiosInstance: AxiosInstance;
  private email?: string;
  private password?: string;
  private baseURL: string;
  private useDirectToken: boolean;

  constructor(config: TokenManagerConfig) {
    this.baseURL = config.baseURL || 'https://api.cakemail.dev';
    this.email = config.email;
    this.password = config.password;

    // Validate configuration
    const hasEmailPassword = config.email && config.password;
    const hasAccessToken = config.accessToken;

    if (!hasEmailPassword && !hasAccessToken) {
      throw new CakemailAuthError(
        'Either email/password or accessToken must be provided'
      );
    }

    if (hasEmailPassword && hasAccessToken) {
      throw new CakemailAuthError(
        'Cannot provide both email/password and accessToken. Choose one authentication method.'
      );
    }

    this.useDirectToken = !!hasAccessToken;

    // If access token provided, cache it immediately
    if (config.accessToken) {
      const expiresIn = config.expiresIn || 3600; // Default 1 hour
      const expiresAt = Date.now() + expiresIn * 1000;

      this.tokenCache = {
        accessToken: config.accessToken,
        refreshToken: config.refreshToken || '',
        expiresAt,
        scope: config.scope || 'read write',
      };
    }

    this.axiosInstance = axios.create({
      baseURL: this.baseURL,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
    });
  }

  /**
   * Get a valid access token, refreshing if necessary
   */
  async getValidToken(): Promise<string> {
    if (this.isTokenValid()) {
      return this.tokenCache!.accessToken;
    }

    // Try to refresh if we have a refresh token
    if (this.tokenCache?.refreshToken) {
      try {
        await this.refreshToken();
        return this.tokenCache!.accessToken;
      } catch (error) {
        // Refresh failed, clear cache and re-authenticate
        this.tokenCache = null;
      }
    }

    // No valid token or refresh failed - authenticate
    await this.authenticate();
    return this.tokenCache!.accessToken;
  }

  /**
   * Authenticate using email and password
   */
  async authenticate(): Promise<void> {
    // If using direct token, no authentication needed
    if (this.useDirectToken) {
      throw new CakemailAuthError(
        'Cannot authenticate with direct token. Token must be refreshed or a new token provided.'
      );
    }

    if (!this.email || !this.password) {
      throw new CakemailAuthError(
        'Email and password are required for authentication'
      );
    }

    try {
      const params = new URLSearchParams({
        grant_type: 'password',
        username: this.email,
        password: this.password,
      });

      // Use params directly instead of toString() to preserve proper encoding
      // URLSearchParams.toString() converts + to space, breaking emails like f+n8n@example.com
      const response = await this.axiosInstance.post<TokenResponse | ChallengeResponse>(
        '/token',
        params
      );

      // Check for MFA challenge
      if ('challenge' in response.data) {
        throw new CakemailMFARequiredError(response.data.challenge);
      }

      const tokenResponse = response.data as TokenResponse;
      this.cacheToken(tokenResponse);
    } catch (error: any) {
      if (error instanceof CakemailMFARequiredError) {
        throw error;
      }

      if (error.response?.status === 401) {
        throw new CakemailAuthError(
          'Authentication failed. Please check your email and password.',
          error
        );
      }

      throw new CakemailAuthError(
        'Failed to authenticate with Cakemail API',
        error
      );
    }
  }

  /**
   * Refresh the access token using refresh token
   */
  async refreshToken(): Promise<void> {
    if (!this.tokenCache?.refreshToken) {
      throw new CakemailAuthError('No refresh token available');
    }

    try {
      const params = new URLSearchParams({
        grant_type: 'refresh_token',
        refresh_token: this.tokenCache.refreshToken,
      });

      // Use params directly to preserve proper encoding
      const response = await this.axiosInstance.post<TokenResponse>(
        '/token',
        params
      );

      this.cacheToken(response.data);
    } catch (error: any) {
      if (error.response?.status === 401) {
        throw new CakemailAuthError('Refresh token expired or invalid', error);
      }

      throw new CakemailAuthError('Failed to refresh access token', error);
    }
  }

  /**
   * Check if current token is valid
   * Uses 5-minute buffer to prevent race conditions
   */
  private isTokenValid(): boolean {
    if (!this.tokenCache) return false;
    if (!this.tokenCache.accessToken) return false;

    // Check expiration with 5-minute buffer
    const bufferMs = 5 * 60 * 1000;
    const now = Date.now();

    return now < this.tokenCache.expiresAt - bufferMs;
  }

  /**
   * Cache token from response
   */
  private cacheToken(response: TokenResponse): void {
    const expiresAt = Date.now() + response.expires_in * 1000;

    this.tokenCache = {
      accessToken: response.access_token,
      refreshToken: response.refresh_token,
      expiresAt,
      scope: response.scope,
    };
  }

  /**
   * Clear cached token
   */
  clearCache(): void {
    this.tokenCache = null;
  }

  /**
   * Get current token info (for debugging)
   */
  getTokenInfo(): { isValid: boolean; expiresAt?: number; scope?: string } {
    if (!this.tokenCache) {
      return { isValid: false };
    }

    return {
      isValid: this.isTokenValid(),
      expiresAt: this.tokenCache.expiresAt,
      scope: this.tokenCache.scope,
    };
  }
}
