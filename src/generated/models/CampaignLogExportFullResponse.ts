/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CampaignLogExportRequestedBy } from './CampaignLogExportRequestedBy';
import type { CampaignLogExportStatus } from './CampaignLogExportStatus';
export type CampaignLogExportFullResponse = {
    id: string;
    campaign_id: number;
    status: CampaignLogExportStatus;
    description?: string;
    requested_by: CampaignLogExportRequestedBy;
    created_on: number;
    expires_on: number;
    progress: number;
};

