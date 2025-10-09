/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AudienceResponse } from './AudienceResponse';
import type { CampaignContentResponse } from './CampaignContentResponse';
import type { CampaignStatus } from './CampaignStatus';
import type { CampaignType } from './CampaignType';
import type { ListSenderResponse } from './ListSenderResponse';
import type { TrackingResponse } from './TrackingResponse';
export type CampaignFullResponse = {
    id: number;
    name?: string;
    audience?: AudienceResponse;
    type?: CampaignType;
    tracking?: TrackingResponse;
    created_on?: number;
    scheduled_for?: number;
    scheduled_on?: number;
    delivery_finished_on?: number;
    sender?: ListSenderResponse;
    reply_to_email?: string;
    content?: CampaignContentResponse;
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
    heatmap_link?: string;
    web_email_link?: string;
    thumbnail_url?: string;
    updated_on?: number;
};

