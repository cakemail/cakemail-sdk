/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { FormContentResponse } from './FormContentResponse';
import type { FormRedirectionsResponse } from './FormRedirectionsResponse';
import type { FormStatus } from './FormStatus';
import type { FormUrlsResponse } from './FormUrlsResponse';
import type { Languages } from './Languages';
export type FormFullResponse = {
    id: string;
    name: string;
    status: FormStatus;
    content: FormContentResponse;
    language: Languages;
    created_on?: number;
    last_updated_on?: number;
    url: FormUrlsResponse;
    /**
     * @deprecated
     */
    thumbnail?: string;
    thumbnail_url?: string;
    redirections: FormRedirectionsResponse;
    list_id?: number;
    double_opt_in?: boolean;
};

