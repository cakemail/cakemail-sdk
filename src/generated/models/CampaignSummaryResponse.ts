/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AudienceSummaryResponse } from './AudienceSummaryResponse';
import type { CampaignStatus } from './CampaignStatus';
import type { CampaignType } from './CampaignType';
import type { ListSenderResponse } from './ListSenderResponse';
export type CampaignSummaryResponse = {
    id: number;
    name?: string;
    audience?: AudienceSummaryResponse;
    type?: CampaignType;
    created_on?: number;
    scheduled_for?: number;
    scheduled_on?: number;
    sender?: ListSenderResponse;
    next_building_step?: string;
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
    web_email_link?: string;
    thumbnail_url?: string;
    updated_on?: number;
};

