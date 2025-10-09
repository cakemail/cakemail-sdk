/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { Encoding } from './Encoding';
import type { SubmitEmailType } from './SubmitEmailType';
import type { TemplateCustomAttributes } from './TemplateCustomAttributes';
import type { TemplateId } from './TemplateId';
export type EmailAPIEmailContent = {
    subject: string;
    html?: string;
    text?: string;
    template?: TemplateId;
    encoding?: Encoding;
    custom_attributes?: Array<TemplateCustomAttributes>;
    /**
     * Type of content.
     *
     * - **marketing**: A marketing email is one that encourages participation in a commercial activity. For example, emails promoting products, services, typically sent to a broad audience. (e.g.,newsletters, promotional offers).
     *
     * - **transactional**: A transactional email does not encourage participation in a commercial activity. For example, emails containing essential information related to a user-initiated actionor account activity (e.g., password resets, order confirmations).
     */
    type: SubmitEmailType;
    /**
     * JSON-LD Email Markup Data
     */
    markup?: Record<string, any>;
};

