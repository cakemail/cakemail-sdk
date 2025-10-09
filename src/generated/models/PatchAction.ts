/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ActionCondition } from './ActionCondition';
import type { ActionType } from './ActionType';
import type { PatchActionEmailSettings } from './PatchActionEmailSettings';
export type PatchAction = {
    name?: string;
    parent_id?: string;
    condition?: ActionCondition;
    delay?: number;
    type?: ActionType;
    email_settings?: PatchActionEmailSettings;
};

