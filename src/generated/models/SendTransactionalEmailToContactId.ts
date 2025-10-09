/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Attachment } from './Attachment';
import type { CustomAttribute } from './CustomAttribute';
import type { SenderAndName } from './SenderAndName';
export type SendTransactionalEmailToContactId = {
    sender?: SenderAndName;
    /**
     * List of temporary custom attributes, overriding the contact's custom attributes. Note: the custom attributes will not be saved to the contact's profile.
     */
    custom_attributes?: Array<CustomAttribute>;
    attachments?: Array<Attachment>;
    resubscribe?: boolean;
    /**
     * Queue ID
     */
    queue?: number;
    contact_id: number;
};

