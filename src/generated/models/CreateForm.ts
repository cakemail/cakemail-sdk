/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { FormContent } from './FormContent';
import type { FormRedirections } from './FormRedirections';
import type { FormStatus } from './FormStatus';
import type { Languages } from './Languages';
export type CreateForm = {
    name: string;
    status?: FormStatus;
    content: FormContent;
    redirections?: FormRedirections;
    list_id: number;
    language: Languages;
    double_opt_in?: boolean;
    type?: string;
};

