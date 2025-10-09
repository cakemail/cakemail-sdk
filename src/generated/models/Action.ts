/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ActionCondition } from './ActionCondition';
import type { ActionEmailSettings } from './ActionEmailSettings';
import type { ActionType } from './ActionType';
export type Action = {
    name: string;
    parent_id?: string;
    condition: ActionCondition;
    delay: number;
    type: ActionType;
    email_settings?: ActionEmailSettings;
};

