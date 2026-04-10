/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { DkimKeySummaryResponse } from './DkimKeySummaryResponse';
export type DeleteDkimKeyResponse = {
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the DKIM key was deleted
     */
    deleted?: boolean;
    /**
     * Deleted DKIM key details
     */
    data: DkimKeySummaryResponse;
};

