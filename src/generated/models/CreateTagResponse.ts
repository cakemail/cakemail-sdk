/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { TagFullResponse } from './TagFullResponse';
export type CreateTagResponse = {
    /**
     * Tag value
     */
    tag: string;
    /**
     * Object type
     */
    object?: string;
    /**
     * Whether the tag was created
     */
    created?: boolean;
    /**
     * Created tag details
     */
    data?: TagFullResponse;
};

