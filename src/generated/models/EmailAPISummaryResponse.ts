/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPISummaryItem } from './EmailAPISummaryItem';
import type { FilterParameters } from './FilterParameters';
import type { HasMorePagination } from './HasMorePagination';
export type EmailAPISummaryResponse = {
    pagination: HasMorePagination;
    parameters: FilterParameters;
    data: Array<EmailAPISummaryItem>;
};

