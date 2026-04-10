/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPIStatsIntervalResponse } from './EmailAPIStatsIntervalResponse';
import type { FilterParameters } from './FilterParameters';
export type EmailAPIStatsResponse = {
    /**
     * Applied filter parameters
     */
    parameters: FilterParameters;
    /**
     * Statistics per interval
     */
    data: Array<EmailAPIStatsIntervalResponse>;
};

