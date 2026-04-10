/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type DkimKeyFullResponse = {
    /**
     * Unique identifier for the DKIM key
     */
    id: number;
    /**
     * Current status of the DKIM key
     */
    status?: string;
    /**
     * DNS selector for the DKIM key
     */
    selector: string;
    /**
     * Domain associated with the DKIM key
     */
    domain: string;
    /**
     * Public key value for DNS record
     */
    public_key: string;
    /**
     * Whether this is the account default DKIM key
     */
    account_default: boolean;
};

