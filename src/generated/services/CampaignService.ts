/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ArchiveCampaignResponse } from '../models/ArchiveCampaignResponse';
import type { CampaignResponse } from '../models/CampaignResponse';
import type { CampaignRevisionsResponse } from '../models/CampaignRevisionsResponse';
import type { CampaignsResponse } from '../models/CampaignsResponse';
import type { CancelCampaignResponse } from '../models/CancelCampaignResponse';
import type { CreateCampaign } from '../models/CreateCampaign';
import type { CreateCampaignResponse } from '../models/CreateCampaignResponse';
import type { DeleteCampaignResponse } from '../models/DeleteCampaignResponse';
import type { LinksResponse } from '../models/LinksResponse';
import type { PatchCampaign } from '../models/PatchCampaign';
import type { PatchCampaignResponse } from '../models/PatchCampaignResponse';
import type { RenderCampaignResponse } from '../models/RenderCampaignResponse';
import type { ResumeCampaignResponse } from '../models/ResumeCampaignResponse';
import type { ScheduleCampaign } from '../models/ScheduleCampaign';
import type { ScheduleCampaignResponse } from '../models/ScheduleCampaignResponse';
import type { SendTestEmail } from '../models/SendTestEmail';
import type { SendTestEmailResponse } from '../models/SendTestEmailResponse';
import type { SuspendCampaignResponse } from '../models/SuspendCampaignResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class CampaignService {
    /**
     * Show all campaigns
     * List all campaigns in the account. Results can be filtered by name,
     * status, and type, and sorted by name, creation date, or scheduled date.
     * @returns CampaignsResponse Successful Response
     * @throws ApiError
     */
    public static listCampaigns({
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
        filter,
        sort,
    }: {
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        page?: number,
        perPage?: number,
        /**
         * Include count in the response
         */
        withCount?: boolean,
        /**
         * Valid Terms:
         * - `status`
         * - `name`
         * - `type`
         * - `list_id`
         *
         * Valid Operators:
         * - `==`
         *
         * Query separator:
         * - `;`
         */
        filter?: string,
        /**
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `name`
         * - `created_on`
         * - `scheduled_for`
         * - `scheduled_on`
         * - `updated_on`
         * - `type`
         */
        sort?: string,
    }): CancelablePromise<CampaignsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/campaigns',
            query: {
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'filter': filter,
                'sort': sort,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Create a campaign
     * Create a new campaign in draft status. Requires a name, audience (list
     * and optional segment), and content. The campaign must be scheduled
     * separately after creation.
     * @returns CreateCampaignResponse Successful Response
     * @throws ApiError
     */
    public static createCampaign({
        requestBody,
        accountId,
    }: {
        requestBody: CreateCampaign,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CreateCampaignResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns',
            query: {
                'account_id': accountId,
            },
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show a campaign details
     * Retrieve the full details of a campaign, including its content,
     * audience, tracking settings, sender, scheduling, and status.
     * @returns CampaignResponse Successful Response
     * @throws ApiError
     */
    public static getCampaign({
        campaignId,
        revisionId,
        accountId,
    }: {
        campaignId: number,
        revisionId?: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CampaignResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/campaigns/{campaign_id}',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'revision_id': revisionId,
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Delete a campaign
     * Delete a campaign. Only campaigns in draft status can be deleted. To
     * remove a delivered or scheduled campaign, archive it instead.
     * @returns DeleteCampaignResponse Successful Response
     * @throws ApiError
     */
    public static deleteCampaign({
        campaignId,
        accountId,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<DeleteCampaignResponse> {
        return __request(OpenAPI, {
            method: 'DELETE',
            url: '/campaigns/{campaign_id}',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Update a campaign
     * Update a campaign's name, content, or tracking settings. All fields are
     * optional — only provided fields are updated. The campaign must be in
     * draft status to update its content.
     * @returns PatchCampaignResponse Successful Response
     * @throws ApiError
     */
    public static patchCampaign({
        campaignId,
        requestBody,
        accountId,
    }: {
        campaignId: number,
        requestBody: PatchCampaign,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<PatchCampaignResponse> {
        return __request(OpenAPI, {
            method: 'PATCH',
            url: '/campaigns/{campaign_id}',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Render a campaign
     * Render a campaign's HTML and text content with merge tags replaced.
     * Returns the final content as it would appear to a recipient.
     * @returns RenderCampaignResponse Successful Response
     * @throws ApiError
     */
    public static renderCampaign({
        campaignId,
        contactId,
        accountId,
    }: {
        campaignId: number,
        contactId?: number,
        accountId?: number,
    }): CancelablePromise<RenderCampaignResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/campaigns/{campaign_id}/render',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'contact_id': contactId,
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Send a test email
     * Send a test email for a campaign to one or more email addresses.
     * The test email renders the campaign content exactly as recipients
     * would see it, including merge tags and tracking links.
     * @returns SendTestEmailResponse Successful Response
     * @throws ApiError
     */
    public static sendTestEmail({
        campaignId,
        requestBody,
        accountId,
    }: {
        campaignId: number,
        requestBody: SendTestEmail,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SendTestEmailResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns/{campaign_id}/send-test',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Schedule a campaign
     * Schedule a campaign for delivery. Optionally specify a date and time
     * to send. If no date is provided, the campaign is sent immediately.
     * The account must have a verified mailing address before scheduling.
     * @returns ScheduleCampaignResponse Successful Response
     * @throws ApiError
     */
    public static scheduleCampaign({
        campaignId,
        accountId,
        requestBody,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        requestBody?: ScheduleCampaign,
    }): CancelablePromise<ScheduleCampaignResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns/{campaign_id}/schedule',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Unschedule a campaign
     * Remove a campaign from the delivery schedule, returning it to draft
     * status. Only works for campaigns that have not yet started delivering.
     * @returns ScheduleCampaignResponse Successful Response
     * @throws ApiError
     */
    public static unscheduleCampaign({
        campaignId,
        accountId,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ScheduleCampaignResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns/{campaign_id}/unschedule',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Reschedule a campaign
     * Change the scheduled delivery date of an already-scheduled campaign.
     * @returns ScheduleCampaignResponse Successful Response
     * @throws ApiError
     */
    public static rescheduleCampaign({
        campaignId,
        accountId,
        requestBody,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        requestBody?: ScheduleCampaign,
    }): CancelablePromise<ScheduleCampaignResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns/{campaign_id}/reschedule',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Suspend a campaign
     * Pause a campaign that is currently delivering. Delivery stops and can
     * be resumed later with the resume endpoint.
     * @returns SuspendCampaignResponse Successful Response
     * @throws ApiError
     */
    public static suspendCampaign({
        campaignId,
        accountId,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SuspendCampaignResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns/{campaign_id}/suspend',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Resume a campaign
     * Resume delivery of a previously suspended campaign.
     * @returns ResumeCampaignResponse Successful Response
     * @throws ApiError
     */
    public static resumeCampaign({
        campaignId,
        accountId,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ResumeCampaignResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns/{campaign_id}/resume',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Cancel a campaign
     * Cancel a campaign that is scheduled or currently delivering. Unlike
     * suspend, a canceled campaign cannot be resumed.
     * @returns CancelCampaignResponse Successful Response
     * @throws ApiError
     */
    public static cancelCampaign({
        campaignId,
        accountId,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<CancelCampaignResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns/{campaign_id}/cancel',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Archive a campaign
     * You can only delete a campaign when the status is draft. However, if you want to remove a campaign from your list of active campaigns, you can archive it.
     * @returns ArchiveCampaignResponse Successful Response
     * @throws ApiError
     */
    public static archiveCampaign({
        campaignId,
        accountId,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ArchiveCampaignResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns/{campaign_id}/archive',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Unarchive a campaign
     * Restore a previously archived campaign back to the active campaign list.
     * @returns ArchiveCampaignResponse Successful Response
     * @throws ApiError
     */
    public static unarchiveCampaign({
        campaignId,
        accountId,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<ArchiveCampaignResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/campaigns/{campaign_id}/unarchive',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show all campaign revisions
     * List all saved revisions of a campaign's content. Each revision
     * captures a snapshot of the campaign at a point in time.
     * @returns CampaignRevisionsResponse Successful Response
     * @throws ApiError
     */
    public static getCampaignRevisions({
        campaignId,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        page?: number,
        perPage?: number,
        /**
         * Include count in the response
         */
        withCount?: boolean,
    }): CancelablePromise<CampaignRevisionsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/campaigns/{campaign_id}/revisions',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show a campaign links
     * List all tracked links in a campaign.
     * @returns LinksResponse Successful Response
     * @throws ApiError
     */
    public static listLinks({
        campaignId,
        accountId,
        page = 1,
        perPage = 50,
        withCount = false,
    }: {
        campaignId: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        page?: number,
        perPage?: number,
        /**
         * Include count in the response
         */
        withCount?: boolean,
    }): CancelablePromise<LinksResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/campaigns/{campaign_id}/links',
            path: {
                'campaign_id': campaignId,
            },
            query: {
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
}
