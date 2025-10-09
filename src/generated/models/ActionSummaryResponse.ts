/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ActionCondition } from './ActionCondition';
import type { ActionType } from './ActionType';
export type ActionSummaryResponse = {
    id: string;
    name: string;
    parent_id?: string;
    condition: ActionCondition;
    delay: number;
    type: ActionType;
    created_on?: number;
    updated_on?: number;
    thumbnail_url: string;
};

