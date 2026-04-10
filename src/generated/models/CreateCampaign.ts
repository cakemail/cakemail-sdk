/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Audience } from './Audience';
import type { CampaignContent } from './CampaignContent';
import type { SenderAndName } from './SenderAndName';
import type { Tracking } from './Tracking';
export type CreateCampaign = {
    /**
     * Name of the campaign
     */
    name: string;
    /**
     * Target audience for the campaign
     */
    audience?: Audience;
    /**
     * Tracking settings for the campaign
     */
    tracking?: Tracking;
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
    content?: CampaignContent;
};

