/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { CampaignLogExportRequestedBy } from './CampaignLogExportRequestedBy';
import type { CampaignLogExportStatus } from './CampaignLogExportStatus';
export type CampaignLogExportFullResponse = {
    /**
     * Export task id
     */
    id: string;
    /**
     * Campaign id
     */
    campaign_id: number;
    /**
     * Export status
     */
    status: CampaignLogExportStatus;
    /**
     * Export description
     */
    description?: string;
    /**
     * User who requested the export
     */
    requested_by: CampaignLogExportRequestedBy;
    /**
     * Creation date (Unix time)
     */
    created_on: number;
    /**
     * Expiration date (Unix time)
     */
    expires_on: number;
    /**
     * Export progress percentage
     */
    progress: number;
};

