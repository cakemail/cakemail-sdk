/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type CampaignStatResponse = {
    /**
     * Number of active email addresses
     */
    active_emails: number;
    /**
     * Total number of bounced emails
     */
    bounces: number;
    /**
     * Percentage of emails that bounced
     */
    bounce_rate: number;
    /**
     * Bounces due to address change
     */
    bounces_address_changed: number;
    /**
     * Bounces due to challenge-response
     */
    bounces_challenge_response: number;
    /**
     * Bounces due to DNS failure
     */
    bounces_dns_failure: number;
    /**
     * Bounces due to full mailbox
     */
    bounces_full_mailbox: number;
    /**
     * Number of hard bounces
     */
    bounces_hard: number;
    /**
     * Bounces due to mail being blocked
     */
    bounces_mail_blocked: number;
    /**
     * Number of soft bounces
     */
    bounces_soft: number;
    /**
     * Number of transient bounces
     */
    bounces_transient: number;
    /**
     * Total number of link clicks
     */
    clicks: number;
    /**
     * Percentage of delivered emails clicked
     */
    click_rate: number;
    /**
     * Percentage of opened emails clicked
     */
    clickthru_rate: number;
    /**
     * Number of email forwards
     */
    forwards: number;
    /**
     * Opens inferred from clicks
     */
    implied_opens: number;
    /**
     * Total number of email opens
     */
    opens: number;
    /**
     * Percentage of delivered emails opened
     */
    open_rate: number;
    /**
     * Number of spam complaints
     */
    spams: number;
    /**
     * Number of emails clicked at least once
     */
    unique_clicks: number;
    /**
     * Number of emails opened at least once
     */
    unique_opens: number;
    /**
     * Number of emails never opened
     */
    unopens: number;
    /**
     * Percentage of emails never opened
     */
    unopen_rate: number;
    /**
     * Number of unsubscribes
     */
    unsubscribes: number;
    /**
     * Percentage of unsubscribes
     */
    unsubscribe_rate: number;
    /**
     * Percentage of spam complaints
     */
    spam_rate: number;
    /**
     * Total number of emails sent
     */
    sent_emails: number;
    /**
     * Percentage of emails successfully sent
     */
    sent_rate: number;
};

