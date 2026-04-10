/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { EmailAPILogsResponse } from '../models/EmailAPILogsResponse';
import type { EmailAPIStatsResponse } from '../models/EmailAPIStatsResponse';
import type { EmailAPISummaryEngagementEnum } from '../models/EmailAPISummaryEngagementEnum';
import type { EmailAPISummaryResponse } from '../models/EmailAPISummaryResponse';
import type { EmailAPISummaryStatus } from '../models/EmailAPISummaryStatus';
import type { EmailTagType } from '../models/EmailTagType';
import type { GetEmailResponse } from '../models/GetEmailResponse';
import type { IntervalEnum } from '../models/IntervalEnum';
import type { ListEmailTagsResponse } from '../models/ListEmailTagsResponse';
import type { LogTypeV2 } from '../models/LogTypeV2';
import type { SubmitEmail } from '../models/SubmitEmail';
import type { SubmitEmailResponse } from '../models/SubmitEmailResponse';
import type { CancelablePromise } from '../core/CancelablePromise';
import { OpenAPI } from '../core/OpenAPI';
import { request as __request } from '../core/request';
export class EmailApiService {
    /**
     * Submit an email
     * Submit an email to be sent.
     *
     * Email status lifecycle:
     * - `submitted`: Email has been submitted to the API using this endpoint.
     * - `queued`: Email has been queued for delivery.
     * - `delivered`: Email has been successfully delivered.
     * - `rejected`: Email has been rejected by the API.  See the `reason` in `metadata` for more information.
     * - `error`: Email has encountered an error.  See the `error` in `metadata` for more information.
     * - `open`: Email has been opened.
     * - `click`: Email has been clicked.
     * - `bounce`: Email has bounced.
     * - `spam`: Email has been marked as spam.
     * - `unsubscribe`: Email has been unsubscribed.
     * - `global_unsubscribe`: Email has been globally unsubscribed (suppressed by user request).
     * @returns SubmitEmailResponse Successful Response
     * @throws ApiError
     */
    public static submitEmail({
        requestBody,
        accountId,
    }: {
        requestBody: SubmitEmail,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<SubmitEmailResponse> {
        return __request(OpenAPI, {
            method: 'POST',
            url: '/v2/emails',
            query: {
                'account_id': accountId,
            },
            body: requestBody,
            mediaType: 'application/json',
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Retrieve a submitted email
     * Retrieve the details and current status of a previously submitted
     * email, including delivery events, timestamps, and rendered content URL.
     * @returns GetEmailResponse Successful Response
     * @throws ApiError
     */
    public static showEmail({
        emailId,
        accountId,
    }: {
        emailId: string,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<GetEmailResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/v2/emails/{email_id}',
            path: {
                'email_id': emailId,
            },
            query: {
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Render a submitted email
     * Render the HTML content of a submitted email. By default returns the
     * final rendered version with merge tags replaced. Use `as_submitted`
     * to see the original content before rendering.
     * @returns string Successful Response
     * @throws ApiError
     */
    public static renderEmail({
        emailId,
        asSubmitted = false,
        tracking = false,
        accountId,
    }: {
        emailId: string,
        /**
         * Render the original submitted content of the email
         */
        asSubmitted?: boolean,
        /**
         * Enable tracking
         */
        tracking?: boolean,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
    }): CancelablePromise<string> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/v2/emails/{email_id}/render',
            path: {
                'email_id': emailId,
            },
            query: {
                'as_submitted': asSubmitted,
                'tracking': tracking,
                'account_id': accountId,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * List Email Tags
     * Email Tags are used to group sent emails into a logical group or category.  This endpoint will return a list of
     * all the Email Tags that have been created for the account.
     *
     * To create a tag, specify its name at send time in the `tags` field of the email object.  If the tag does not exist,
     * it will be created automatically.
     *
     * Use the `type` parameter to filter tags from the `emails` or `events` table, optionally combined with
     * `start_time`, `end_time`, and a `tags` filter for complex queries.
     * @returns ListEmailTagsResponse Successful Response
     * @throws ApiError
     */
    public static listEmailTags({
        type,
        startTime,
        endTime,
        accountId,
        page = 1,
        perPage = 50,
        withCount = true,
        name,
        tags,
    }: {
        /**
         * Query tags from the `emails` or `events` table. Required when using `start_time`, `end_time`, or `tags` filters.
         */
        type?: EmailTagType,
        startTime?: number,
        endTime?: number,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        page?: number,
        perPage?: number,
        /**
         * Include count in the response
         */
        withCount?: boolean,
        /**
         * Tag name to filter by, with optional operator.
         *
         * #### Operators:
         * ==: Exact match (default)
         * !=: Not equal
         * ~~: Like (anywhere in the email)
         * !~: Not like (anywhere in the email)
         *
         */
        name?: string,
        /**
         * ### Recursive Filter Query Language
         *
         * The filter is a JSON object that represents a recursive query structure. It uses the logical operators `and`, `or`, `not` and `is` as keys, with the following types of values:
         *
         * 1. **`object`**: A nested filter object that defines additional conditions.
         *
         * 2. **`string`**: A condition expressed as a single string.
         *
         * 3. **`array`**: An array of strings (conditions) or nested filter objects.
         *
         *
         * - The `and` and `or` operators accept `object` and `array`
         *
         * - The `not` operator accepts `object` and `string`
         *
         * - The `is` operator accepts `object` and `string`
         *
         * ### Examples
         *
         * #### 1. Simple condition with a string
         *
         * ```json
         * { "is": "condition1" }
         * ```
         *
         * #### 2. Array of strings
         *
         * ```json
         * { "or": ["condition1", "condition2"] }
         * ```
         *
         * #### 3. Nested filter object
         *
         * ```json
         * { "not": { "and": ["condition1", "condition2"] } }
         * ```
         *
         * #### 4. Complex recursive query
         *
         * ```json
         * { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and": ["condition3", "condition4"] } } ] }
         * ```
         *
         *
         */
        tags?: string,
    }): CancelablePromise<ListEmailTagsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/email-tags',
            query: {
                'type': type,
                'start_time': startTime,
                'end_time': endTime,
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'with_count': withCount,
                'name': name,
                'tags': tags,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show Email API activity logs
     * List individual Email API activity events (deliveries, opens, clicks,
     * bounces, etc.). Filterable by time range, log type, tags, and providers.
     * @returns EmailAPILogsResponse Successful Response
     * @throws ApiError
     */
    public static getEmailApiLogs({
        logType,
        emailId,
        isoTime = false,
        accountId,
        page = 1,
        perPage = 50,
        startTime,
        endTime,
        tags,
        providers,
        sort = '-time',
    }: {
        logType?: LogTypeV2,
        emailId?: string,
        /**
         * Convert timestamps to human readable ISO format
         */
        isoTime?: boolean,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        page?: number,
        perPage?: number,
        /**
         * Start time for the report, defaults to 7 days ago.
         */
        startTime?: number,
        /**
         * End time for the report, defaults to the current time.
         */
        endTime?: number,
        /**
         * ### Recursive Filter Query Language
         *
         * The filter is a JSON object that represents a recursive query structure. It uses the logical operators `and`, `or`, `not` and `is` as keys, with the following types of values:
         *
         * 1. **`object`**: A nested filter object that defines additional conditions.
         *
         * 2. **`string`**: A condition expressed as a single string.
         *
         * 3. **`array`**: An array of strings (conditions) or nested filter objects.
         *
         *
         * - The `and` and `or` operators accept `object` and `array`
         *
         * - The `not` operator accepts `object` and `string`
         *
         * - The `is` operator accepts `object` and `string`
         *
         * ### Examples
         *
         * #### 1. Simple condition with a string
         *
         * ```json
         * { "is": "condition1" }
         * ```
         *
         * #### 2. Array of strings
         *
         * ```json
         * { "or": ["condition1", "condition2"] }
         * ```
         *
         * #### 3. Nested filter object
         *
         * ```json
         * { "not": { "and": ["condition1", "condition2"] } }
         * ```
         *
         * #### 4. Complex recursive query
         *
         * ```json
         * { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and": ["condition3", "condition4"] } } ] }
         * ```
         *
         *
         */
        tags?: string,
        /**
         * ### Recursive Filter Query Language
         *
         * The filter is a JSON object that represents a recursive query structure. It uses the logical operators `and`, `or`, `not` and `is` as keys, with the following types of values:
         *
         * 1. **`object`**: A nested filter object that defines additional conditions.
         *
         * 2. **`string`**: A condition expressed as a single string.
         *
         * 3. **`array`**: An array of strings (conditions) or nested filter objects.
         *
         *
         * - The `and` and `or` operators accept `object` and `array`
         *
         * - The `not` operator accepts `object` and `string`
         *
         * - The `is` operator accepts `object` and `string`
         *
         * ### Examples
         *
         * #### 1. Simple condition with a string
         *
         * ```json
         * { "is": "condition1" }
         * ```
         *
         * #### 2. Array of strings
         *
         * ```json
         * { "or": ["condition1", "condition2"] }
         * ```
         *
         * #### 3. Nested filter object
         *
         * ```json
         * { "not": { "and": ["condition1", "condition2"] } }
         * ```
         *
         * #### 4. Complex recursive query
         *
         * ```json
         * { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and": ["condition3", "condition4"] } } ] }
         * ```
         *
         *
         */
        providers?: string,
        /**
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `id`
         * - `time`
         * - `submitted_time`
         * - `type`
         * - `provider`
         */
        sort?: string,
    }): CancelablePromise<EmailAPILogsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/v2/logs/emails',
            query: {
                'log_type': logType,
                'email_id': emailId,
                'iso_time': isoTime,
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'start_time': startTime,
                'end_time': endTime,
                'tags': tags,
                'providers': providers,
                'sort': sort,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show Email API activity summary
     * Get a per-email summary of Email API activity, showing each email's
     * latest status, engagement, and delivery details. Filterable by email
     * address, status, engagement level, tags, and providers.
     * @returns EmailAPISummaryResponse Successful Response
     * @throws ApiError
     */
    public static getEmailApiSummary({
        emailId,
        engagement,
        status,
        isoTime = false,
        accountId,
        page = 1,
        perPage = 50,
        startTime,
        endTime,
        tags,
        providers,
        sort = '-submitted_time',
        email,
    }: {
        emailId?: string,
        engagement?: EmailAPISummaryEngagementEnum,
        status?: EmailAPISummaryStatus,
        /**
         * Convert timestamps to human readable ISO format
         */
        isoTime?: boolean,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        page?: number,
        perPage?: number,
        /**
         * Start time for the report, defaults to 7 days ago.
         */
        startTime?: number,
        /**
         * End time for the report, defaults to the current time.
         */
        endTime?: number,
        /**
         * ### Recursive Filter Query Language
         *
         * The filter is a JSON object that represents a recursive query structure. It uses the logical operators `and`, `or`, `not` and `is` as keys, with the following types of values:
         *
         * 1. **`object`**: A nested filter object that defines additional conditions.
         *
         * 2. **`string`**: A condition expressed as a single string.
         *
         * 3. **`array`**: An array of strings (conditions) or nested filter objects.
         *
         *
         * - The `and` and `or` operators accept `object` and `array`
         *
         * - The `not` operator accepts `object` and `string`
         *
         * - The `is` operator accepts `object` and `string`
         *
         * ### Examples
         *
         * #### 1. Simple condition with a string
         *
         * ```json
         * { "is": "condition1" }
         * ```
         *
         * #### 2. Array of strings
         *
         * ```json
         * { "or": ["condition1", "condition2"] }
         * ```
         *
         * #### 3. Nested filter object
         *
         * ```json
         * { "not": { "and": ["condition1", "condition2"] } }
         * ```
         *
         * #### 4. Complex recursive query
         *
         * ```json
         * { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and": ["condition3", "condition4"] } } ] }
         * ```
         *
         *
         */
        tags?: string,
        /**
         * ### Recursive Filter Query Language
         *
         * The filter is a JSON object that represents a recursive query structure. It uses the logical operators `and`, `or`, `not` and `is` as keys, with the following types of values:
         *
         * 1. **`object`**: A nested filter object that defines additional conditions.
         *
         * 2. **`string`**: A condition expressed as a single string.
         *
         * 3. **`array`**: An array of strings (conditions) or nested filter objects.
         *
         *
         * - The `and` and `or` operators accept `object` and `array`
         *
         * - The `not` operator accepts `object` and `string`
         *
         * - The `is` operator accepts `object` and `string`
         *
         * ### Examples
         *
         * #### 1. Simple condition with a string
         *
         * ```json
         * { "is": "condition1" }
         * ```
         *
         * #### 2. Array of strings
         *
         * ```json
         * { "or": ["condition1", "condition2"] }
         * ```
         *
         * #### 3. Nested filter object
         *
         * ```json
         * { "not": { "and": ["condition1", "condition2"] } }
         * ```
         *
         * #### 4. Complex recursive query
         *
         * ```json
         * { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and": ["condition3", "condition4"] } } ] }
         * ```
         *
         *
         */
        providers?: string,
        /**
         * Sort term and direction, using syntax `[-|+]term`.
         *
         * Valid terms:
         * - `submitted_time`
         */
        sort?: string,
        /**
         * Email address to filter by, with optional operator.
         *
         * #### Operators:
         * ==: Exact match (default)
         * !=: Not equal
         * ~~: Like (anywhere in the email)
         * !~: Not like (anywhere in the email)
         *
         */
        email?: string,
    }): CancelablePromise<EmailAPISummaryResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/logs/emails-summary',
            query: {
                'email_id': emailId,
                'engagement': engagement,
                'status': status,
                'iso_time': isoTime,
                'account_id': accountId,
                'page': page,
                'per_page': perPage,
                'start_time': startTime,
                'end_time': endTime,
                'tags': tags,
                'providers': providers,
                'sort': sort,
                'email': email,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
    /**
     * Show Email API statistics
     * Generate email statistics for the Email API.
     *
     * Statistics are aggregated with a minimum granularity of 5 minutes. As a result, the
     * returned intervals may extend beyond the requested time range. Intervals are always
     * whole, except for the last interval if the requested end time is the current time.
     * @returns EmailAPIStatsResponse Successful Response
     * @throws ApiError
     */
    public static getEmailApiStats({
        interval,
        isoTime,
        accountId,
        startTime,
        endTime,
        providers,
        tags,
    }: {
        interval?: IntervalEnum,
        /**
         * Convert timestamps to human readable ISO format
         */
        isoTime?: boolean,
        /**
         * Optional Account ID to be used for the request
         */
        accountId?: number,
        /**
         * Start time for the report.
         */
        startTime?: number,
        /**
         * End time for the report.
         */
        endTime?: number,
        /**
         * ### Recursive Filter Query Language
         *
         * The filter is a JSON object that represents a recursive query structure. It uses the logical operators `and`, `or`, `not` and `is` as keys, with the following types of values:
         *
         * 1. **`object`**: A nested filter object that defines additional conditions.
         *
         * 2. **`string`**: A condition expressed as a single string.
         *
         * 3. **`array`**: An array of strings (conditions) or nested filter objects.
         *
         *
         * - The `and` and `or` operators accept `object` and `array`
         *
         * - The `not` operator accepts `object` and `string`
         *
         * - The `is` operator accepts `object` and `string`
         *
         * ### Examples
         *
         * #### 1. Simple condition with a string
         *
         * ```json
         * { "is": "condition1" }
         * ```
         *
         * #### 2. Array of strings
         *
         * ```json
         * { "or": ["condition1", "condition2"] }
         * ```
         *
         * #### 3. Nested filter object
         *
         * ```json
         * { "not": { "and": ["condition1", "condition2"] } }
         * ```
         *
         * #### 4. Complex recursive query
         *
         * ```json
         * { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and": ["condition3", "condition4"] } } ] }
         * ```
         *
         *
         */
        providers?: string,
        /**
         * ### Recursive Filter Query Language
         *
         * The filter is a JSON object that represents a recursive query structure. It uses the logical operators `and`, `or`, `not` and `is` as keys, with the following types of values:
         *
         * 1. **`object`**: A nested filter object that defines additional conditions.
         *
         * 2. **`string`**: A condition expressed as a single string.
         *
         * 3. **`array`**: An array of strings (conditions) or nested filter objects.
         *
         *
         * - The `and` and `or` operators accept `object` and `array`
         *
         * - The `not` operator accepts `object` and `string`
         *
         * - The `is` operator accepts `object` and `string`
         *
         * ### Examples
         *
         * #### 1. Simple condition with a string
         *
         * ```json
         * { "is": "condition1" }
         * ```
         *
         * #### 2. Array of strings
         *
         * ```json
         * { "or": ["condition1", "condition2"] }
         * ```
         *
         * #### 3. Nested filter object
         *
         * ```json
         * { "not": { "and": ["condition1", "condition2"] } }
         * ```
         *
         * #### 4. Complex recursive query
         *
         * ```json
         * { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and": ["condition3", "condition4"] } } ] }
         * ```
         *
         *
         */
        tags?: string,
    }): CancelablePromise<EmailAPIStatsResponse> {
        return __request(OpenAPI, {
            method: 'GET',
            url: '/v2/reports/emails',
            query: {
                'interval': interval,
                'iso_time': isoTime,
                'account_id': accountId,
                'start_time': startTime,
                'end_time': endTime,
                'providers': providers,
                'tags': tags,
            },
            errors: {
                400: `Bad Request`,
                422: `Validation Error`,
                500: `Internal Server Error`,
            },
        });
    }
}
