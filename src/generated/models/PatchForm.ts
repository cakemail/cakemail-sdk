/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { FormContent } from './FormContent';
import type { FormRedirections } from './FormRedirections';
import type { Languages } from './Languages';
export type PatchForm = {
    name?: string;
    status?: string;
    content?: FormContent;
    redirections?: FormRedirections;
    list_id?: number;
    language?: Languages;
    double_opt_in?: boolean;
};

