/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type EmailAPIStatsIntervalResponse = {
    interval_start: (number | string);
    interval_end: (number | string);
    submitted: number;
    rejected: number;
    error: number;
    queued: number;
    processed: number;
    delivered: number;
    unique_open: number;
    unique_click: number;
    open: number;
    click: number;
    bounce: number;
    hard_bounce: number;
    soft_bounce: number;
    spam: number;
    unsubscribe: number;
    global_unsubscribe: number;
    unique_open_rate: number;
    unique_click_rate: number;
    open_rate: number;
    click_rate: number;
    clickthru_rate: number;
    delivery_rate: number;
    error_rate: number;
    reject_rate: number;
    bounce_rate: number;
    global_unsubscribe_rate: number;
    unsubscribe_rate: number;
    spam_rate: number;
};

