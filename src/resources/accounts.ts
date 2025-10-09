import { HttpClient } from '../http/client';
import {
  Account,
  CreateAccountRequest,
  UpdateAccountRequest,
  AccountFilters,
  PaginatedResponse,
  ListQueryParams,
  OperationOptions,
} from '../types';

/**
 * Accounts resource client
 */
export class AccountsClient {
  constructor(private httpClient: HttpClient) {}

  /**
   * Get current account (self)
   */
  async getSelf(): Promise<Account> {
    return this.httpClient.get<Account>('/accounts/self');
  }

  /**
   * Get account by ID
   */
  async get(accountId: number, options?: OperationOptions): Promise<Account> {
    const url = this.buildUrl(`/accounts/${accountId}`, options);
    return this.httpClient.get<Account>(url);
  }

  /**
   * List accounts with pagination and filters
   */
  async list(
    params?: ListQueryParams & AccountFilters,
    options?: OperationOptions
  ): Promise<PaginatedResponse<Account>> {
    const url = this.buildUrl('/accounts', options);
    return this.httpClient.get<PaginatedResponse<Account>>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Create a new account
   */
  async create(
    data: CreateAccountRequest,
    options?: OperationOptions
  ): Promise<Account> {
    const url = this.buildUrl('/accounts', options);
    return this.httpClient.post<Account>(url, data);
  }

  /**
   * Update an existing account
   */
  async update(
    accountId: number,
    data: UpdateAccountRequest,
    options?: OperationOptions
  ): Promise<Account> {
    const url = this.buildUrl(`/accounts/${accountId}`, options);
    return this.httpClient.patch<Account>(url, data);
  }

  /**
   * Delete an account
   */
  async delete(accountId: number, options?: OperationOptions): Promise<void> {
    const url = this.buildUrl(`/accounts/${accountId}`, options);
    return this.httpClient.delete<void>(url);
  }

  /**
   * Get child accounts of a parent account
   */
  async getChildren(
    parentAccountId: number,
    params?: ListQueryParams,
    options?: OperationOptions
  ): Promise<PaginatedResponse<Account>> {
    const url = this.buildUrl(
      `/accounts/${parentAccountId}/children`,
      options
    );
    return this.httpClient.get<PaginatedResponse<Account>>(url, {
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
