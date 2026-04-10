/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SenderFullResponse } from './SenderFullResponse';
export type ConfirmSenderResponse = {
    /**
     * Whether the sender was confirmed
     */
    confirmed?: boolean;
    /**
     * Object type
     */
    object?: string;
    /**
     * Confirmed sender details
     */
    data: SenderFullResponse;
};

