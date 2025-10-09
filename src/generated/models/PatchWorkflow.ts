/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { WorkflowAudience } from './WorkflowAudience';
import type { WorkflowFromBlueprint } from './WorkflowFromBlueprint';
import type { WorkflowTrigger } from './WorkflowTrigger';
export type PatchWorkflow = {
    name?: string;
    goal?: string;
    description?: string;
    trigger?: WorkflowTrigger;
    audience?: WorkflowAudience;
    blueprint?: WorkflowFromBlueprint;
};

