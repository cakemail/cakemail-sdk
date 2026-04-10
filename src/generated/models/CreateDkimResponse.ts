/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { DkimKeySummaryResponse } from './DkimKeySummaryResponse';
export type CreateDkimResponse = {
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the DKIM key was created
     */
    created?: boolean;
    /**
     * Created DKIM key details
     */
    data: DkimKeySummaryResponse;
};

