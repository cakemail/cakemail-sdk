import { HttpClient } from '../http/client';
import {
  Segment,
  CreateSegmentRequest,
  UpdateSegmentRequest,
  PaginatedResponse,
  ListQueryParams,
  OperationOptions,
  Contact,
} from '../types';

/**
 * Segments resource client
 */
export class SegmentsClient {
  constructor(private httpClient: HttpClient) {}

  /**
   * List all segments for a list
   */
  async list(
    listId: number,
    params?: ListQueryParams,
    options?: OperationOptions
  ): Promise<PaginatedResponse<Segment>> {
    const url = this.buildUrl(`/lists/${listId}/segments`, options);
    return this.httpClient.get<PaginatedResponse<Segment>>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Get segment by ID
   */
  async get(
    listId: number,
    segmentId: number,
    options?: OperationOptions
  ): Promise<Segment> {
    const url = this.buildUrl(`/lists/${listId}/segments/${segmentId}`, options);
    return this.httpClient.get<Segment>(url);
  }

  /**
   * Create a new segment
   */
  async create(
    listId: number,
    data: CreateSegmentRequest,
    options?: OperationOptions
  ): Promise<Segment> {
    const url = this.buildUrl(`/lists/${listId}/segments`, options);
    return this.httpClient.post<Segment>(url, data);
  }

  /**
   * Update an existing segment
   */
  async update(
    listId: number,
    segmentId: number,
    data: UpdateSegmentRequest,
    options?: OperationOptions
  ): Promise<Segment> {
    const url = this.buildUrl(`/lists/${listId}/segments/${segmentId}`, options);
    return this.httpClient.patch<Segment>(url, data);
  }

  /**
   * Delete a segment
   */
  async delete(
    listId: number,
    segmentId: number,
    options?: OperationOptions
  ): Promise<void> {
    const url = this.buildUrl(`/lists/${listId}/segments/${segmentId}`, options);
    return this.httpClient.delete<void>(url);
  }

  /**
   * List contacts in a segment
   */
  async listContacts(
    listId: number,
    segmentId: number,
    params?: ListQueryParams,
    options?: OperationOptions
  ): Promise<PaginatedResponse<Contact>> {
    const url = this.buildUrl(
      `/lists/${listId}/segments/${segmentId}/contacts`,
      options
    );
    return this.httpClient.get<PaginatedResponse<Contact>>(url, {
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
