/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Audience } from './Audience';
import type { CampaignContent } from './CampaignContent';
import type { SenderAndName } from './SenderAndName';
import type { Tracking } from './Tracking';
export type CreateCampaign = {
    name: string;
    audience?: Audience;
    tracking?: Tracking;
    sender?: SenderAndName;
    /**
     * Specify a different reply-to email address than the sender
     */
    reply_to_email?: string;
    content?: CampaignContent;
};

