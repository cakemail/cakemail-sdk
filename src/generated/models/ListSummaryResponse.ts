/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ListSenderResponse } from './ListSenderResponse';
export type ListSummaryResponse = {
    id: number;
    name: string;
    status: string;
    language: string;
    created_on?: number;
    default_sender: ListSenderResponse;
};

