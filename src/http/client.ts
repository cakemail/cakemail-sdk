import axios, { AxiosInstance, AxiosRequestConfig, AxiosResponse } from 'axios';
import { TokenManager } from '../auth/token-manager';
import {
  CakemailAPIError,
  CakemailNetworkError,
  CakemailError,
} from '../errors';

/**
 * HTTP client configuration
 */
export interface HttpClientConfig {
  baseURL: string;
  tokenManager: TokenManager;
  timeout?: number;
  maxRetries?: number;
}

/**
 * HTTP client with automatic token management and retry logic
 */
export class HttpClient {
  private axiosInstance: AxiosInstance;
  private tokenManager: TokenManager;
  private maxRetries: number;

  constructor(config: HttpClientConfig) {
    this.tokenManager = config.tokenManager;
    this.maxRetries = config.maxRetries || 3;

    this.axiosInstance = axios.create({
      baseURL: config.baseURL,
      timeout: config.timeout || 30000,
      headers: {
        'Content-Type': 'application/json',
        'User-Agent': 'Cakemail-SDK-Node/1.0.0',
      },
    });

    this.setupInterceptors();
  }

  /**
   * Setup request and response interceptors
   */
  private setupInterceptors(): void {
    // Request interceptor: Add authentication token
    this.axiosInstance.interceptors.request.use(
      async (config) => {
        const token = await this.tokenManager.getValidToken();
        config.headers.Authorization = `Bearer ${token}`;
        return config;
      },
      (error) => Promise.reject(error)
    );

    // Response interceptor: Handle errors
    this.axiosInstance.interceptors.response.use(
      (response) => response,
      async (error) => {
        if (error.response) {
          // HTTP error response from server
          const apiError = CakemailAPIError.fromResponse(error.response);

          // Handle token expiration (401) - retry once
          if (error.response.status === 401 && !error.config._retry) {
            error.config._retry = true;
            await this.tokenManager.refreshToken();
            return this.axiosInstance.request(error.config);
          }

          throw apiError;
        } else if (error.request) {
          // Network error (no response received)
          throw new CakemailNetworkError(
            'Network error: No response received from Cakemail API',
            error
          );
        } else {
          // Request setup error
          throw new CakemailError('Request configuration error', error);
        }
      }
    );
  }

  /**
   * Retry wrapper with exponential backoff
   */
  private async retryWithBackoff<T>(
    operation: () => Promise<T>,
    attempt: number = 0
  ): Promise<T> {
    try {
      return await operation();
    } catch (error: any) {
      const shouldRetry =
        error instanceof CakemailNetworkError ||
        (error instanceof CakemailAPIError && error.statusCode >= 500);

      if (shouldRetry && attempt < this.maxRetries) {
        const delayMs = Math.min(1000 * Math.pow(2, attempt), 10000);
        await this.sleep(delayMs);
        return this.retryWithBackoff(operation, attempt + 1);
      }

      throw error;
    }
  }

  /**
   * Sleep helper
   */
  private sleep(ms: number): Promise<void> {
    return new Promise((resolve) => setTimeout(resolve, ms));
  }

  /**
   * GET request
   */
  async get<T>(url: string, config?: AxiosRequestConfig): Promise<T> {
    return this.retryWithBackoff(async () => {
      const response = await this.axiosInstance.get<T>(url, config);
      return response.data;
    });
  }

  /**
   * POST request
   */
  async post<T>(
    url: string,
    data?: any,
    config?: AxiosRequestConfig
  ): Promise<T> {
    return this.retryWithBackoff(async () => {
      const response = await this.axiosInstance.post<T>(url, data, config);
      return response.data;
    });
  }

  /**
   * PATCH request
   */
  async patch<T>(
    url: string,
    data?: any,
    config?: AxiosRequestConfig
  ): Promise<T> {
    return this.retryWithBackoff(async () => {
      const response = await this.axiosInstance.patch<T>(url, data, config);
      return response.data;
    });
  }

  /**
   * PUT request
   */
  async put<T>(
    url: string,
    data?: any,
    config?: AxiosRequestConfig
  ): Promise<T> {
    return this.retryWithBackoff(async () => {
      const response = await this.axiosInstance.put<T>(url, data, config);
      return response.data;
    });
  }

  /**
   * DELETE request
   */
  async delete<T>(url: string, config?: AxiosRequestConfig): Promise<T> {
    return this.retryWithBackoff(async () => {
      const response = await this.axiosInstance.delete<T>(url, config);
      return response.data;
    });
  }
}
