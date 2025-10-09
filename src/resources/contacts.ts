import { HttpClient } from '../http/client';
import {
  Contact,
  CreateContactRequest,
  UpdateContactRequest,
  ContactFilters,
  BulkContactOperation,
  BulkOperationResult,
  PaginatedResponse,
  ListQueryParams,
  OperationOptions,
} from '../types';

/**
 * Contacts resource client
 */
export class ContactsClient {
  constructor(private httpClient: HttpClient) {}

  /**
   * Get contact by ID
   */
  async get(contactId: number, options?: OperationOptions): Promise<Contact> {
    const url = this.buildUrl(`/contacts/${contactId}`, options);
    return this.httpClient.get<Contact>(url);
  }

  /**
   * Get contact by email
   */
  async getByEmail(
    email: string,
    options?: OperationOptions
  ): Promise<Contact> {
    const url = this.buildUrl('/contacts/email', options);
    return this.httpClient.get<Contact>(url, {
      params: { email },
    });
  }

  /**
   * List contacts with pagination and filters
   */
  async list(
    params?: ListQueryParams & ContactFilters,
    options?: OperationOptions
  ): Promise<PaginatedResponse<Contact>> {
    const url = this.buildUrl('/contacts', options);
    return this.httpClient.get<PaginatedResponse<Contact>>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Create a new contact
   */
  async create(
    data: CreateContactRequest,
    options?: OperationOptions
  ): Promise<Contact> {
    const url = this.buildUrl('/contacts', options);
    return this.httpClient.post<Contact>(url, data);
  }

  /**
   * Update an existing contact
   */
  async update(
    contactId: number,
    data: UpdateContactRequest,
    options?: OperationOptions
  ): Promise<Contact> {
    const url = this.buildUrl(`/contacts/${contactId}`, options);
    return this.httpClient.patch<Contact>(url, data);
  }

  /**
   * Delete a contact
   */
  async delete(contactId: number, options?: OperationOptions): Promise<void> {
    const url = this.buildUrl(`/contacts/${contactId}`, options);
    return this.httpClient.delete<void>(url);
  }

  /**
   * Subscribe contact to a list
   */
  async subscribe(
    contactId: number,
    listId: number,
    options?: OperationOptions
  ): Promise<Contact> {
    const url = this.buildUrl(`/contacts/${contactId}/subscribe`, options);
    return this.httpClient.post<Contact>(url, { list_id: listId });
  }

  /**
   * Unsubscribe contact from a list
   */
  async unsubscribe(
    contactId: number,
    listId: number,
    options?: OperationOptions
  ): Promise<Contact> {
    const url = this.buildUrl(`/contacts/${contactId}/unsubscribe`, options);
    return this.httpClient.post<Contact>(url, { list_id: listId });
  }

  /**
   * Add tags to contact
   */
  async addTags(
    contactId: number,
    tags: string[],
    options?: OperationOptions
  ): Promise<Contact> {
    const url = this.buildUrl(`/contacts/${contactId}/tags`, options);
    return this.httpClient.post<Contact>(url, { tags });
  }

  /**
   * Remove tags from contact
   */
  async removeTags(
    contactId: number,
    tags: string[],
    options?: OperationOptions
  ): Promise<Contact> {
    const url = this.buildUrl(`/contacts/${contactId}/tags`, options);
    return this.httpClient.delete<Contact>(url, {
      data: { tags },
    });
  }

  /**
   * Bulk operation on contacts
   */
  async bulkOperation(
    operation: BulkContactOperation,
    options?: OperationOptions
  ): Promise<BulkOperationResult> {
    const url = this.buildUrl('/contacts/bulk', options);
    return this.httpClient.post<BulkOperationResult>(url, operation);
  }

  /**
   * Import contacts from CSV
   */
  async importCSV(
    file: Buffer | string,
    listId: number,
    options?: OperationOptions
  ): Promise<{ job_id: string; status: string }> {
    const url = this.buildUrl('/contacts/import', options);
    return this.httpClient.post(url, {
      file,
      list_id: listId,
    });
  }

  /**
   * Export contacts to CSV
   */
  async exportCSV(
    filters?: ContactFilters,
    options?: OperationOptions
  ): Promise<{ download_url: string; expires_at: string }> {
    const url = this.buildUrl('/contacts/export', options);
    return this.httpClient.post(url, { filters });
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
