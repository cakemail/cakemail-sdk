import { HttpClient } from '../http/client';
import {
  List,
  CreateListRequest,
  UpdateListRequest,
  ListFilters,
  ListStatistics,
  PaginatedResponse,
  ListQueryParams,
  OperationOptions,
} from '../types';

/**
 * Lists resource client
 */
export class ListsClient {
  constructor(private httpClient: HttpClient) {}

  /**
   * Get list by ID
   */
  async get(listId: number, options?: OperationOptions): Promise<List> {
    const url = this.buildUrl(`/lists/${listId}`, options);
    return this.httpClient.get<List>(url);
  }

  /**
   * List all lists with pagination and filters
   */
  async list(
    params?: ListQueryParams & ListFilters,
    options?: OperationOptions
  ): Promise<PaginatedResponse<List>> {
    const url = this.buildUrl('/lists', options);
    return this.httpClient.get<PaginatedResponse<List>>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Create a new list
   */
  async create(
    data: CreateListRequest,
    options?: OperationOptions
  ): Promise<List> {
    const url = this.buildUrl('/lists', options);
    return this.httpClient.post<List>(url, data);
  }

  /**
   * Update an existing list
   */
  async update(
    listId: number,
    data: UpdateListRequest,
    options?: OperationOptions
  ): Promise<List> {
    const url = this.buildUrl(`/lists/${listId}`, options);
    return this.httpClient.patch<List>(url, data);
  }

  /**
   * Delete a list
   */
  async delete(listId: number, options?: OperationOptions): Promise<void> {
    const url = this.buildUrl(`/lists/${listId}`, options);
    return this.httpClient.delete<void>(url);
  }

  /**
   * Get list statistics
   */
  async getStatistics(
    listId: number,
    options?: OperationOptions
  ): Promise<ListStatistics> {
    const url = this.buildUrl(`/lists/${listId}/statistics`, options);
    return this.httpClient.get<ListStatistics>(url);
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
