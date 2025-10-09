/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
/**
 * Default: 'false'
 *
 * Send a double opt-in/confirmation email
 * - __new__ : send only if the email is new to the list
 * - __not_active__ : send only if the contact is not already active
 * - __true__ : send the email regardless of contact status
 * - __false__ : do not send the email
 */
export type DoubleOptIn = 'true' | 'false' | 'new' | 'not_active';
