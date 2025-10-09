/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { WorkflowAudience } from './WorkflowAudience';
import type { WorkflowStatus } from './WorkflowStatus';
import type { WorkflowTrigger } from './WorkflowTrigger';
export type WorkflowResponse = {
    id: string;
    name?: string;
    description?: string;
    goal?: string;
    status?: WorkflowStatus;
    trigger?: WorkflowTrigger;
    audience?: WorkflowAudience;
    created_on?: number;
    updated_on?: number;
    activated_on?: number;
};

