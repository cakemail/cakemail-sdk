/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { AttachmentType } from './AttachmentType';
export type Attachment = {
    /**
     * File name
     */
    filename: string;
    /**
     * Content Type
     */
    type: AttachmentType;
    /**
     * Base64-encoded attachment content
     */
    content: string;
};

