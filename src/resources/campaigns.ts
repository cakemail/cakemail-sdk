import { HttpClient } from '../http/client';
import {
  Campaign,
  CreateCampaignRequest,
  UpdateCampaignRequest,
  ScheduleCampaignRequest,
  CampaignFilters,
  CampaignStatistics,
  PaginatedResponse,
  ListQueryParams,
  OperationOptions,
} from '../types';

/**
 * Campaigns resource client
 */
export class CampaignsClient {
  constructor(private httpClient: HttpClient) {}

  /**
   * Get campaign by ID
   */
  async get(campaignId: number, options?: OperationOptions): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}`, options);
    return this.httpClient.get<Campaign>(url);
  }

  /**
   * List campaigns with pagination and filters
   */
  async list(
    params?: ListQueryParams & CampaignFilters,
    options?: OperationOptions
  ): Promise<PaginatedResponse<Campaign>> {
    const url = this.buildUrl('/campaigns', options);
    return this.httpClient.get<PaginatedResponse<Campaign>>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Create a new campaign
   */
  async create(
    data: CreateCampaignRequest,
    options?: OperationOptions
  ): Promise<Campaign> {
    const url = this.buildUrl('/campaigns', options);
    return this.httpClient.post<Campaign>(url, data);
  }

  /**
   * Update an existing campaign
   */
  async update(
    campaignId: number,
    data: UpdateCampaignRequest,
    options?: OperationOptions
  ): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}`, options);
    return this.httpClient.patch<Campaign>(url, data);
  }

  /**
   * Delete a campaign
   */
  async delete(campaignId: number, options?: OperationOptions): Promise<void> {
    const url = this.buildUrl(`/campaigns/${campaignId}`, options);
    return this.httpClient.delete<void>(url);
  }

  /**
   * Schedule a campaign
   */
  async schedule(
    campaignId: number,
    data: ScheduleCampaignRequest,
    options?: OperationOptions
  ): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}/schedule`, options);
    return this.httpClient.post<Campaign>(url, data);
  }

  /**
   * Unschedule a campaign
   */
  async unschedule(campaignId: number, options?: OperationOptions): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}/unschedule`, options);
    return this.httpClient.post<Campaign>(url);
  }

  /**
   * Reschedule a campaign
   */
  async reschedule(
    campaignId: number,
    data: ScheduleCampaignRequest,
    options?: OperationOptions
  ): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}/reschedule`, options);
    return this.httpClient.post<Campaign>(url, data);
  }

  /**
   * Suspend a sending campaign
   */
  async suspend(campaignId: number, options?: OperationOptions): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}/suspend`, options);
    return this.httpClient.post<Campaign>(url);
  }

  /**
   * Resume a paused campaign
   */
  async resume(
    campaignId: number,
    options?: OperationOptions
  ): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}/resume`, options);
    return this.httpClient.post<Campaign>(url);
  }

  /**
   * Cancel a scheduled campaign
   */
  async cancel(
    campaignId: number,
    options?: OperationOptions
  ): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}/cancel`, options);
    return this.httpClient.post<Campaign>(url);
  }

  /**
   * Archive a campaign
   */
  async archive(campaignId: number, options?: OperationOptions): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}/archive`, options);
    return this.httpClient.post<Campaign>(url);
  }

  /**
   * Unarchive a campaign
   */
  async unarchive(campaignId: number, options?: OperationOptions): Promise<Campaign> {
    const url = this.buildUrl(`/campaigns/${campaignId}/unarchive`, options);
    return this.httpClient.post<Campaign>(url);
  }

  /**
   * Send a test email
   */
  async sendTest(
    campaignId: number,
    emails: string[],
    options?: OperationOptions
  ): Promise<{ sent: boolean; recipients: string[] }> {
    const url = this.buildUrl(`/campaigns/${campaignId}/send-test`, options);
    return this.httpClient.post(url, { emails });
  }

  /**
   * Get campaign links
   */
  async getLinks(
    campaignId: number,
    options?: OperationOptions
  ): Promise<{ data: Array<{ id: number; url: string; clicks: number }> }> {
    const url = this.buildUrl(`/campaigns/${campaignId}/links`, options);
    return this.httpClient.get(url);
  }

  /**
   * Render campaign (preview)
   */
  async render(
    campaignId: number,
    options?: OperationOptions
  ): Promise<{ html: string; text: string; subject: string }> {
    const url = this.buildUrl(`/campaigns/${campaignId}/render`, options);
    return this.httpClient.get(url);
  }

  /**
   * Get campaign revisions
   */
  async getRevisions(
    campaignId: number,
    options?: OperationOptions
  ): Promise<{ data: Array<{ id: number; campaign_id: number; created_on: string }> }> {
    const url = this.buildUrl(`/campaigns/${campaignId}/revisions`, options);
    return this.httpClient.get(url);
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
