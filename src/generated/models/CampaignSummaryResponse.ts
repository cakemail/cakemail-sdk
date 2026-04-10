/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AudienceSummaryResponse } from './AudienceSummaryResponse';
import type { CampaignStatus } from './CampaignStatus';
import type { CampaignType } from './CampaignType';
import type { ListSenderResponse } from './ListSenderResponse';
export type CampaignSummaryResponse = {
    /**
     * Unique campaign identifier
     */
    id: number;
    /**
     * Campaign name
     */
    name?: string;
    /**
     * Target audience (list and optional segment)
     */
    audience?: AudienceSummaryResponse;
    /**
     * Campaign type
     */
    type?: CampaignType;
    /**
     * Creation timestamp (Unix epoch)
     */
    created_on?: number;
    /**
     * Scheduled delivery timestamp (Unix epoch)
     */
    scheduled_for?: number;
    /**
     * When the campaign was scheduled (Unix epoch)
     */
    scheduled_on?: number;
    /**
     * Sender name and email
     */
    sender?: ListSenderResponse;
    /**
     * Next step needed before scheduling
     */
    next_building_step?: string;
    /**
     * Campaign lifecycle status
     */
    status?: CampaignStatus;
    /**
     * Whether the campaign is suspended/paused
     */
    suspended?: boolean;
    /**
     * Whether the campaign is over the limits of your plan
     */
    over_limit?: boolean;
    /**
     * Whether the campaign is under review and on hold
     */
    under_review?: boolean;
    /**
     * URL to view the campaign in a browser
     */
    web_email_link?: string;
    /**
     * URL to the campaign thumbnail image
     */
    thumbnail_url?: string;
    /**
     * Last update timestamp (Unix epoch)
     */
    updated_on?: number;
};

