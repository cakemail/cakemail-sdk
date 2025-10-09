/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { ActionCondition } from './ActionCondition';
import type { ActionEmailBlueprintSettings } from './ActionEmailBlueprintSettings';
import type { ActionType } from './ActionType';
export type ActionBlueprint = {
    id: string;
    created_on?: number;
    updated_on?: number;
    name: string;
    parent_id?: string;
    condition: ActionCondition;
    delay: number;
    type: ActionType;
    email_settings?: ActionEmailBlueprintSettings;
};

