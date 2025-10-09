import { HttpClient } from '../http/client';
import {
  SubmitEmailRequest,
  SubmitEmailResponse,
  Email,
  RenderEmailParams,
  OperationOptions,
} from '../types';

/**
 * Email API v2 resource client
 */
export class EmailClient {
  constructor(private httpClient: HttpClient) {}

  /**
   * Submit an email to be sent
   */
  async submit(
    data: SubmitEmailRequest,
    options?: OperationOptions
  ): Promise<SubmitEmailResponse> {
    const url = this.buildUrl('/v2/emails', options);
    return this.httpClient.post<SubmitEmailResponse>(url, data);
  }

  /**
   * Retrieve a submitted email
   */
  async retrieve(
    emailId: string,
    options?: OperationOptions
  ): Promise<Email> {
    const url = this.buildUrl(`/v2/emails/${emailId}`, options);
    return this.httpClient.get<Email>(url);
  }

  /**
   * Render a submitted email (returns HTML string)
   */
  async render(
    emailId: string,
    params?: RenderEmailParams,
    options?: OperationOptions
  ): Promise<string> {
    const url = this.buildUrl(`/v2/emails/${emailId}/render`, options);
    return this.httpClient.get<string>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Build URL with optional account_id query parameter
   */
  private buildUrl(path: string, options?: OperationOptions): string {
    if (!options?.accountId) {
      return path;
    }

    const separator = path.includes('?') ? '&' : '?';
    return `${path}${separator}account_id=${options.accountId}`;
  }

  /**
   * Clean undefined parameters from query params
   */
  private cleanParams(params?: Record<string, any>): Record<string, any> {
    if (!params) return {};

    return Object.entries(params).reduce(
      (acc, [key, value]) => {
        if (value !== undefined && value !== null) {
          acc[key] = value;
        }
        return acc;
      },
      {} as Record<string, any>
    );
  }
}
