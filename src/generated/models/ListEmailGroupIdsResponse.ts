/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailGroupId } from './EmailGroupId';
import type { Pagination } from './Pagination';
export type ListEmailGroupIdsResponse = {
    /**
     * Pagination details
     */
    pagination: Pagination;
    /**
     * List of email group ids
     */
    data: Array<EmailGroupId>;
};

