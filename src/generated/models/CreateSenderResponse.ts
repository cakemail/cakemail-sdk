/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { SenderFullResponse } from './SenderFullResponse';
export type CreateSenderResponse = {
    /**
     * Unique identifier of the created sender
     */
    id: string;
    /**
     * Whether the sender was created
     */
    created?: boolean;
    /**
     * Object type
     */
    object?: string;
    /**
     * Created sender details
     */
    data: SenderFullResponse;
};

