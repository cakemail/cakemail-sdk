import { HttpClient } from '../http/client';
import {
  CustomAttribute,
  CreateCustomAttributeRequest,
  CustomAttributeFilters,
  PaginatedResponse,
  OperationOptions,
} from '../types';

/**
 * Custom Attributes resource client
 */
export class CustomAttributesClient {
  constructor(private httpClient: HttpClient) {}

  /**
   * List all custom attributes for a list
   */
  async list(
    listId: number,
    params?: CustomAttributeFilters,
    options?: OperationOptions
  ): Promise<PaginatedResponse<CustomAttribute>> {
    const url = this.buildUrl(`/lists/${listId}/custom-attributes`, options);
    return this.httpClient.get<PaginatedResponse<CustomAttribute>>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Get a specific custom attribute
   */
  async get(
    listId: number,
    name: string,
    options?: OperationOptions
  ): Promise<CustomAttribute> {
    const url = this.buildUrl(`/lists/${listId}/custom-attributes/${name}`, options);
    return this.httpClient.get<CustomAttribute>(url);
  }

  /**
   * Create a custom attribute
   */
  async create(
    listId: number,
    data: CreateCustomAttributeRequest,
    options?: OperationOptions
  ): Promise<CustomAttribute> {
    const url = this.buildUrl(`/lists/${listId}/custom-attributes`, options);
    return this.httpClient.post<CustomAttribute>(url, data);
  }

  /**
   * Delete a custom attribute
   */
  async delete(
    listId: number,
    name: string,
    options?: OperationOptions
  ): Promise<void> {
    const url = this.buildUrl(`/lists/${listId}/custom-attributes/${name}`, options);
    return this.httpClient.delete<void>(url);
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
