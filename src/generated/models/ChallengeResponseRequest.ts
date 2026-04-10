/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Scope } from './Scope';
export type ChallengeResponseRequest = {
    challenge: string;
    code: string;
    scopes?: Array<Scope>;
    expiration_seconds?: number;
};

