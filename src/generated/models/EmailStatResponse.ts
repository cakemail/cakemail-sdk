/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type EmailStatResponse = {
    /**
     * Date as Unix timestamp
     */
    date: number;
    /**
     * Number of emails sent on this date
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
     * Percentage of spam complaints
     */
    spam_rate: number;
};

