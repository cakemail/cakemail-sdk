/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Audience } from './Audience';
import type { PatchCampaignContent } from './PatchCampaignContent';
import type { PatchTracking } from './PatchTracking';
import type { SenderAndName } from './SenderAndName';
export type PatchCampaign = {
    name?: string;
    audience?: Audience;
    tracking?: PatchTracking;
    sender?: SenderAndName;
    /**
     * Specify a different reply-to email address than the sender
     */
    reply_to_email?: string;
    content?: PatchCampaignContent;
};

