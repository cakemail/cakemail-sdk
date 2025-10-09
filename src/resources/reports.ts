import { HttpClient } from '../http/client';
import {
  CampaignStats,
  CampaignLinkStats,
  ListStats,
  AccountStats,
  CampaignReportExport,
  CreateCampaignReportExportRequest,
  ReportQueryParams,
  PaginatedResponse,
  OperationOptions,
} from '../types';

/**
 * Reports resource client
 */
export class ReportsClient {
  constructor(private httpClient: HttpClient) {}

  /**
   * Get campaign statistics
   */
  async getCampaignStats(
    campaignId: number,
    params?: ReportQueryParams,
    options?: OperationOptions
  ): Promise<CampaignStats> {
    const url = this.buildUrl(`/reports/campaigns/${campaignId}`, options);
    return this.httpClient.get<CampaignStats>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Get campaign link statistics
   */
  async getCampaignLinksStats(
    campaignId: number,
    params?: ReportQueryParams,
    options?: OperationOptions
  ): Promise<PaginatedResponse<CampaignLinkStats>> {
    const url = this.buildUrl(`/reports/campaigns/${campaignId}/links`, options);
    return this.httpClient.get<PaginatedResponse<CampaignLinkStats>>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Get list statistics
   */
  async getListStats(
    listId: number,
    params?: ReportQueryParams,
    options?: OperationOptions
  ): Promise<ListStats> {
    const url = this.buildUrl(`/reports/lists/${listId}`, options);
    return this.httpClient.get<ListStats>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Get self account statistics
   */
  async getSelfAccountStats(
    params?: ReportQueryParams,
    options?: OperationOptions
  ): Promise<AccountStats> {
    const url = this.buildUrl('/reports/accounts/self', options);
    return this.httpClient.get<AccountStats>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Get account statistics
   */
  async getAccountStats(
    accountId: number,
    params?: ReportQueryParams,
    options?: OperationOptions
  ): Promise<AccountStats> {
    const url = this.buildUrl(`/reports/accounts/${accountId}`, options);
    return this.httpClient.get<AccountStats>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * List campaign report exports
   */
  async listCampaignExports(
    params?: ReportQueryParams,
    options?: OperationOptions
  ): Promise<PaginatedResponse<CampaignReportExport>> {
    const url = this.buildUrl('/reports/campaigns-exports', options);
    return this.httpClient.get<PaginatedResponse<CampaignReportExport>>(url, {
      params: this.cleanParams(params),
    });
  }

  /**
   * Create campaign report export
   */
  async createCampaignExport(
    data: CreateCampaignReportExportRequest,
    options?: OperationOptions
  ): Promise<CampaignReportExport> {
    const url = this.buildUrl('/reports/campaigns-exports', options);
    return this.httpClient.post<CampaignReportExport>(url, data);
  }

  /**
   * Get campaign report export
   */
  async getCampaignExport(
    exportId: string,
    options?: OperationOptions
  ): Promise<CampaignReportExport> {
    const url = this.buildUrl(`/reports/campaigns-exports/${exportId}`, options);
    return this.httpClient.get<CampaignReportExport>(url);
  }

  /**
   * Download campaign report export
   */
  async downloadCampaignExport(
    exportId: string,
    options?: OperationOptions
  ): Promise<Buffer> {
    const url = this.buildUrl(`/reports/campaigns-exports/${exportId}/download`, options);
    return this.httpClient.get<Buffer>(url, {
      responseType: 'arraybuffer',
    });
  }

  /**
   * Delete campaign report export
   */
  async deleteCampaignExport(
    exportId: string,
    options?: OperationOptions
  ): Promise<void> {
    const url = this.buildUrl(`/reports/campaigns-exports/${exportId}`, options);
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
