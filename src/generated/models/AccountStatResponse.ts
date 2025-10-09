/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPIStatResponse } from './EmailAPIStatResponse';
export type AccountStatResponse = {
    active_contacts: number;
    sent_emails: number;
    sent_campaign_emails: number;
    sent_action_emails: number;
    sent_email_emails: number;
    open_rate: number;
    bounce_rate: number;
    click_rate: number;
    spam_rate: number;
    unsubscribe_rate: number;
    emails_usage: number;
    contacts_usage: number;
    bounces_hard: number;
    bounce_hard_rate: number;
    spams: number;
    current_lists: number;
    email_api?: EmailAPIStatResponse;
};

