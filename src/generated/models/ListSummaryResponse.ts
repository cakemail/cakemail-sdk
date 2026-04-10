/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListSenderResponse } from './ListSenderResponse';
export type ListSummaryResponse = {
    /**
     * Unique list identifier
     */
    id: number;
    /**
     * List name
     */
    name: string;
    /**
     * List status: active, archived, or deleted
     */
    status: string;
    /**
     * Default language for the list (e.g. en_US)
     */
    language: string;
    /**
     * Creation timestamp (Unix epoch)
     */
    created_on?: number;
    /**
     * Default sender identity for campaigns
     */
    default_sender: ListSenderResponse;
};

