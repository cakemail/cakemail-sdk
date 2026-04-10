/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type EmailAPIStatsIntervalResponse = {
    /**
     * Start of the interval
     */
    interval_start: (number | string);
    /**
     * End of the interval
     */
    interval_end: (number | string);
    /**
     * Number of emails submitted
     */
    submitted: number;
    /**
     * Number of emails rejected
     */
    rejected: number;
    /**
     * Number of emails that errored
     */
    error: number;
    /**
     * Number of emails queued for delivery
     */
    queued: number;
    /**
     * Number of emails processed
     */
    processed: number;
    /**
     * Number of emails delivered
     */
    delivered: number;
    /**
     * Number of emails opened at least once
     */
    unique_open: number;
    /**
     * Number of emails clicked at least once
     */
    unique_click: number;
    /**
     * Total number of email opens
     */
    open: number;
    /**
     * Total number of link clicks
     */
    click: number;
    /**
     * Total number of bounced emails
     */
    bounce: number;
    /**
     * Number of hard bounces
     */
    hard_bounce: number;
    /**
     * Number of soft bounces
     */
    soft_bounce: number;
    /**
     * Number of spam complaints
     */
    spam: number;
    /**
     * Number of unsubscribes
     */
    unsubscribe: number;
    /**
     * Number of global unsubscribes
     */
    global_unsubscribe: number;
    /**
     * Percentage of unique opens
     */
    unique_open_rate: number;
    /**
     * Percentage of unique clicks
     */
    unique_click_rate: number;
    /**
     * Percentage of email opens
     */
    open_rate: number;
    /**
     * Percentage of emails clicked
     */
    click_rate: number;
    /**
     * Percentage of opened emails clicked
     */
    clickthru_rate: number;
    /**
     * Percentage of emails delivered
     */
    delivery_rate: number;
    /**
     * Percentage of emails that errored
     */
    error_rate: number;
    /**
     * Percentage of emails rejected
     */
    reject_rate: number;
    /**
     * Percentage of emails that bounced
     */
    bounce_rate: number;
    /**
     * Percentage of global unsubscribes
     */
    global_unsubscribe_rate: number;
    /**
     * Percentage of unsubscribes
     */
    unsubscribe_rate: number;
    /**
     * Percentage of spam complaints
     */
    spam_rate: number;
};

