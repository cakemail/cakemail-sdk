/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Audience } from './Audience';
import type { PatchCampaignContent } from './PatchCampaignContent';
import type { PatchTracking } from './PatchTracking';
import type { SenderAndName } from './SenderAndName';
export type PatchCampaign = {
    /**
     * Name of the campaign
     */
    name?: string;
    /**
     * Target audience for the campaign
     */
    audience?: Audience;
    /**
     * Tracking settings for the campaign
     */
    tracking?: PatchTracking;
    /**
     * Sender email and name for the campaign
     */
    sender?: SenderAndName;
    /**
     * Specify a different reply-to email address than the sender
     */
    reply_to_email?: string;
    /**
     * Email content of the campaign
     */
    content?: PatchCampaignContent;
};

