import { CakemailError } from './base';
import type { AxiosResponse } from 'axios';

/**
 * API error with HTTP status code and response details
 */
export class CakemailAPIError extends CakemailError {
  constructor(
    message: string,
    public readonly statusCode: number,
    public readonly responseBody?: any,
    public readonly requestId?: string
  ) {
    super(message);
    this.name = 'CakemailAPIError';
  }

  /**
   * Factory method to create error from Axios response
   */
  static fromResponse(response: AxiosResponse): CakemailAPIError {
    const { status, data } = response;
    const message = data?.message || data?.error || `HTTP ${status} error`;
    const requestId = response.headers['x-request-id'];

    return new CakemailAPIError(message, status, data, requestId);
  }

  /**
   * Get user-friendly error message for n8n users
   */
  getUserFriendlyMessage(): string {
    switch (this.statusCode) {
      case 400:
        return `Invalid request: ${this.message}. Please check your parameters.`;
      case 401:
        return 'Authentication failed. Please check your credentials.';
      case 403:
        return `Access denied: ${this.message}. You may not have permission to access this resource.`;
      case 404:
        return `Resource not found: ${this.message}`;
      case 422:
        return `Validation error: ${this.message}`;
      case 429:
        return 'Rate limit exceeded. Please wait before retrying.';
      case 500:
      case 502:
      case 503:
        return `Cakemail service error. Please try again later.${this.requestId ? ` (Request ID: ${this.requestId})` : ''}`;
      default:
        return `API error (${this.statusCode}): ${this.message}`;
    }
  }
}
