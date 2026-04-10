/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPIStatResponse } from './EmailAPIStatResponse';
export type AccountStatResponse = {
    /**
     * Total active contacts in the account
     */
    active_contacts: number;
    /**
     * Total emails sent across all channels
     */
    sent_emails: number;
    /**
     * Emails sent via campaigns
     */
    sent_campaign_emails: number;
    /**
     * Emails sent via automations
     */
    sent_action_emails: number;
    /**
     * Emails sent via transactional email
     */
    sent_email_emails: number;
    /**
     * Overall open rate percentage
     */
    open_rate: number;
    /**
     * Overall bounce rate percentage
     */
    bounce_rate: number;
    /**
     * Overall click rate percentage
     */
    click_rate: number;
    /**
     * Overall spam complaint rate percentage
     */
    spam_rate: number;
    /**
     * Overall unsubscribe rate percentage
     */
    unsubscribe_rate: number;
    /**
     * Email quota usage percentage
     */
    emails_usage: number;
    /**
     * Contact quota usage percentage
     */
    contacts_usage: number;
    /**
     * Total hard bounces
     */
    bounces_hard: number;
    /**
     * Hard bounce rate percentage
     */
    bounce_hard_rate: number;
    /**
     * Total spam complaints
     */
    spams: number;
    /**
     * Number of contact lists in the account
     */
    current_lists: number;
    /**
     * Email API statistics
     */
    email_api?: EmailAPIStatResponse;
};

