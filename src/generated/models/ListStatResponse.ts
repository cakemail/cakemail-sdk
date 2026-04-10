/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type ListStatResponse = {
    /**
     * Number of active contacts
     */
    active_contacts: number;
    /**
     * Number of contacts pending confirmation
     */
    pending_contacts: number;
    /**
     * Number of invalid contacts
     */
    invalid_contacts: number;
    /**
     * Number of unsubscribed contacts
     */
    unsubscribed_contacts: number;
    /**
     * Number of flagged contacts
     */
    flagged_contacts: number;
    /**
     * Number of deleted contacts
     */
    deleted_contacts: number;
    /**
     * Total number of emails sent
     */
    sent_emails: number;
    /**
     * Percentage of delivered emails opened
     */
    open_rate: number;
    /**
     * Percentage of emails that bounced
     */
    bounce_rate: number;
    /**
     * Percentage of delivered emails clicked
     */
    click_rate: number;
    /**
     * Percentage of opened emails clicked
     */
    clickthru_rate: number;
    /**
     * Percentage of unsubscribes
     */
    unsubscribe_rate: number;
    /**
     * Percentage of spam complaints
     */
    spam_rate: number;
};

