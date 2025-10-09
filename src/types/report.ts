/**
 * Report types
 */

/**
 * Campaign statistics
 */
export interface CampaignStats {
  campaign_id: number;
  list_id: number;
  sent: number;
  delivered: number;
  opened: number;
  clicked: number;
  bounced: number;
  unsubscribed: number;
  spam_reported: number;
  unique_opens: number;
  unique_clicks: number;
  open_rate: number;
  click_rate: number;
  bounce_rate: number;
  unsubscribe_rate: number;
  spam_rate: number;
  created_at: string;
  updated_at: string;
}

/**
 * Campaign link statistics
 */
export interface CampaignLinkStats {
  link_id: string;
  url: string;
  clicks: number;
  unique_clicks: number;
  click_rate: number;
}

/**
 * List statistics
 */
export interface ListStats {
  list_id: number;
  total_contacts: number;
  active_contacts: number;
  unsubscribed_contacts: number;
  bounced_contacts: number;
  spam_contacts: number;
  pending_contacts: number;
  growth_rate: number;
  churn_rate: number;
  created_at: string;
  updated_at: string;
}

/**
 * Account statistics
 */
export interface AccountStats {
  account_id: number;
  total_campaigns: number;
  total_lists: number;
  total_contacts: number;
  emails_sent: number;
  emails_delivered: number;
  emails_opened: number;
  emails_clicked: number;
  created_at: string;
  updated_at: string;
}

/**
 * Campaign report export
 */
export interface CampaignReportExport {
  id: string;
  status: 'pending' | 'processing' | 'completed' | 'failed';
  download_url?: string;
  expires_at?: string;
  created_at: string;
  updated_at: string;
}

/**
 * Create campaign report export request
 */
export interface CreateCampaignReportExportRequest {
  campaign_ids?: number[];
  start_date?: string;
  end_date?: string;
  format?: 'csv' | 'excel';
}

/**
 * Report query parameters
 */
export interface ReportQueryParams {
  start_date?: string;
  end_date?: string;
  per_page?: number;
  page?: number;
}
