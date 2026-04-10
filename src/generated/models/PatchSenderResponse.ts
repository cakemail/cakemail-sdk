/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SenderFullResponse } from './SenderFullResponse';
export type PatchSenderResponse = {
    /**
     * Unique identifier of the updated sender
     */
    id: string;
    /**
     * Whether the sender was updated
     */
    updated?: boolean;
    /**
     * Object type
     */
    object?: string;
    /**
     * Updated sender details
     */
    data: SenderFullResponse;
};

