# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/sender_and_name"
require_relative "../types/email_api_email_content"
require_relative "../types/email_tracking"
require_relative "../types/additional_email_header"
require_relative "types/attachment"
require_relative "../types/submit_email_response"
require_relative "../types/get_email_response"
require_relative "../types/email_tag_type"
require_relative "../types/list_email_tags_response"
require_relative "../types/log_type_v_2"
require_relative "../types/email_api_logs_response"
require_relative "../types/email_api_summary_engagement_enum"
require_relative "../types/email_api_summary_status"
require_relative "../types/email_api_summary_response"
require_relative "../types/interval_enum"
require_relative "../types/email_api_stats_response"
require "async"

module CakemailApiClient
  class EmailApiClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::EmailApiClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Submit an email to be sent.
    #  Email status lifecycle:
    #  - `submitted`: Email has been submitted to the API using this endpoint.
    #  - `queued`: Email has been queued for delivery.
    #  - `delivered`: Email has been successfully delivered.
    #  - `rejected`: Email has been rejected by the API.  See the `reason` in
    #  `metadata` for more information.
    #  - `error`: Email has encountered an error.  See the `error` in `metadata` for
    #  more information.
    #  - `open`: Email has been opened.
    #  - `click`: Email has been clicked.
    #  - `bounce`: Email has bounced.
    #  - `spam`: Email has been marked as spam.
    #  - `unsubscribe`: Email has been unsubscribed.
    #  - `global_unsubscribe`: Email has been globally unsubscribed (suppressed by user
    #  request).
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param sender [Hash] Sender name and email addressRequest of type CakemailApiClient::SenderAndName, as a Hash
    #   * :id (String)
    #   * :name (String)
    # @param content [Hash] Email content (subject, HTML, text, or template)Request of type CakemailApiClient::EmailApiEmailContent, as a Hash
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :template (Hash)
    #     * :id (Integer)
    #     * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :encoding (CakemailApiClient::Encoding)
    #   * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :type (CakemailApiClient::SubmitEmailType)
    #   * :markup (Hash{String => Object})
    # @param email [String] Recipient's email address
    # @param list_id [Integer] List ID
    # @param contact_id [Integer] Contact ID.
    # @param tags [Array<String>] List of tags to apply to the email
    # @param tracking [Hash] Tracking options for opens and clicksRequest of type CakemailApiClient::EmailTracking, as a Hash
    #   * :opens (Boolean)
    #   * :clicks_html (Boolean)
    #   * :clicks_text (Boolean)
    # @param additional_headers [Array<Hash>] Custom mail headersRequest of type Array<CakemailApiClient::AdditionalEmailHeader>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param without_list_management [Boolean] If set to true, the email will not be added to the list management system. This
    #  is only available to accounts with dedicated IPs.
    # @param email_attachment [CakemailApiClient::EmailAttachment, Array<CakemailApiClient::EmailAttachment>] One or more file attachments
    # @param attachment [Object]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SubmitEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.submit_email(sender: { id: "id" }, content: { subject: "subject" })
    def submit_email(sender:, content:, account_id: nil, email: nil, list_id: nil, contact_id: nil, tags: nil,
                     tracking: nil, additional_headers: nil, without_list_management: nil, email_attachment: nil, attachment: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          sender: sender,
          content: content,
          email: email,
          list_id: list_id,
          contact_id: contact_id,
          tags: tags,
          tracking: tracking,
          additional_headers: additional_headers,
          without_list_management: without_list_management,
          email_attachment: email_attachment,
          attachment: attachment
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/v2/emails"
      end
      CakemailApiClient::SubmitEmailResponse.from_json(json_object: response.body)
    end

    # Retrieve the details and current status of a previously submitted
    #  email, including delivery events, timestamps, and rendered content URL.
    #
    # @param email_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_email(email_id: "email_id")
    def show_email(email_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/v2/emails/#{email_id}"
      end
      CakemailApiClient::GetEmailResponse.from_json(json_object: response.body)
    end

    # Render the HTML content of a submitted email. By default returns the
    #  final rendered version with merge tags replaced. Use `as_submitted`
    #  to see the original content before rendering.
    #
    # @param email_id [String]
    # @param as_submitted [Boolean] Render the original submitted content of the email
    # @param tracking [Boolean] Enable tracking
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_email(email_id: "email_id")
    def render_email(email_id:, as_submitted: nil, tracking: nil, account_id: nil, request_options: nil)
      @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "as_submitted": as_submitted,
          "tracking": tracking,
          "account_id": account_id
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/v2/emails/#{email_id}/render"
      end
    end

    # Email Tags are used to group sent emails into a logical group or category.  This
    #  endpoint will return a list of
    #  all the Email Tags that have been created for the account.
    #  To create a tag, specify its name at send time in the `tags` field of the email
    #  object.  If the tag does not exist,
    #  it will be created automatically.
    #  Use the `type` parameter to filter tags from the `emails` or `events` table,
    #  optionally combined with
    #  `start_time`, `end_time`, and a `tags` filter for complex queries.
    #
    # @param type [CakemailApiClient::EmailTagType] Query tags from the `emails` or `events` table. Required when using
    #  `start_time`, `end_time`, or `tags` filters.
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param name [String] Tag name to filter by, with optional operator.
    #  #### Operators:
    #  ==: Exact match (default)
    #  !=: Not equal
    #  ~~: Like (anywhere in the email)
    #  !~: Not like (anywhere in the email)
    # @param tags [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListEmailTagsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_email_tags(name: "tag1~~tag")
    def list_email_tags(type: nil, start_time: nil, end_time: nil, account_id: nil, page: nil, per_page: nil,
                        with_count: nil, name: nil, tags: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "type": type,
          "start_time": start_time,
          "end_time": end_time,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "name": name,
          "tags": tags
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/email-tags"
      end
      CakemailApiClient::ListEmailTagsResponse.from_json(json_object: response.body)
    end

    # List individual Email API activity events (deliveries, opens, clicks,
    #  bounces, etc.). Filterable by time range, log type, tags, and providers.
    #
    # @param log_type [CakemailApiClient::LogTypeV2]
    # @param email_id [String]
    # @param iso_time [Boolean] Convert timestamps to human readable ISO format
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param start_time [Integer] Start time for the report, defaults to 7 days ago.
    # @param end_time [Integer] End time for the report, defaults to the current time.
    # @param tags [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param providers [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `time`
    #  - `submitted_time`
    #  - `type`
    #  - `provider`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailApiLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_email_api_logs
    def get_email_api_logs(log_type: nil, email_id: nil, iso_time: nil, account_id: nil, page: nil, per_page: nil,
                           start_time: nil, end_time: nil, tags: nil, providers: nil, sort: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "log_type": log_type,
          "email_id": email_id,
          "iso_time": iso_time,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "start_time": start_time,
          "end_time": end_time,
          "tags": tags,
          "providers": providers,
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/v2/logs/emails"
      end
      CakemailApiClient::EmailApiLogsResponse.from_json(json_object: response.body)
    end

    # Get a per-email summary of Email API activity, showing each email's
    #  latest status, engagement, and delivery details. Filterable by email
    #  address, status, engagement level, tags, and providers.
    #
    # @param email_id [String]
    # @param engagement [CakemailApiClient::EmailApiSummaryEngagementEnum]
    # @param status [CakemailApiClient::EmailApiSummaryStatus]
    # @param iso_time [Boolean] Convert timestamps to human readable ISO format
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param start_time [Integer] Start time for the report, defaults to 7 days ago.
    # @param end_time [Integer] End time for the report, defaults to the current time.
    # @param tags [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param providers [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `submitted_time`
    # @param email [String] Email address to filter by, with optional operator.
    #  #### Operators:
    #  ==: Exact match (default)
    #  !=: Not equal
    #  ~~: Like (anywhere in the email)
    #  !~: Not like (anywhere in the email)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailApiSummaryResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_email_api_summary(email: "localpart@domain.com")
    def get_email_api_summary(email_id: nil, engagement: nil, status: nil, iso_time: nil, account_id: nil, page: nil,
                              per_page: nil, start_time: nil, end_time: nil, tags: nil, providers: nil, sort: nil, email: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "email_id": email_id,
          "engagement": engagement,
          "status": status,
          "iso_time": iso_time,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "start_time": start_time,
          "end_time": end_time,
          "tags": tags,
          "providers": providers,
          "sort": sort,
          "email": email
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/emails-summary"
      end
      CakemailApiClient::EmailApiSummaryResponse.from_json(json_object: response.body)
    end

    # Generate email statistics for the Email API.
    #  Statistics are aggregated with a minimum granularity of 5 minutes. As a result,
    #  the
    #  returned intervals may extend beyond the requested time range. Intervals are
    #  always
    #  whole, except for the last interval if the requested end time is the current
    #  time.
    #
    # @param interval [CakemailApiClient::IntervalEnum]
    # @param iso_time [Boolean] Convert timestamps to human readable ISO format
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param start_time [Integer] Start time for the report.
    # @param end_time [Integer] End time for the report.
    # @param providers [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param tags [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailApiStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_email_api_stats
    def get_email_api_stats(interval: nil, iso_time: nil, account_id: nil, start_time: nil, end_time: nil,
                            providers: nil, tags: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "interval": interval,
          "iso_time": iso_time,
          "account_id": account_id,
          "start_time": start_time,
          "end_time": end_time,
          "providers": providers,
          "tags": tags
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/v2/reports/emails"
      end
      CakemailApiClient::EmailApiStatsResponse.from_json(json_object: response.body)
    end
  end

  class AsyncEmailApiClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncEmailApiClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Submit an email to be sent.
    #  Email status lifecycle:
    #  - `submitted`: Email has been submitted to the API using this endpoint.
    #  - `queued`: Email has been queued for delivery.
    #  - `delivered`: Email has been successfully delivered.
    #  - `rejected`: Email has been rejected by the API.  See the `reason` in
    #  `metadata` for more information.
    #  - `error`: Email has encountered an error.  See the `error` in `metadata` for
    #  more information.
    #  - `open`: Email has been opened.
    #  - `click`: Email has been clicked.
    #  - `bounce`: Email has bounced.
    #  - `spam`: Email has been marked as spam.
    #  - `unsubscribe`: Email has been unsubscribed.
    #  - `global_unsubscribe`: Email has been globally unsubscribed (suppressed by user
    #  request).
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param sender [Hash] Sender name and email addressRequest of type CakemailApiClient::SenderAndName, as a Hash
    #   * :id (String)
    #   * :name (String)
    # @param content [Hash] Email content (subject, HTML, text, or template)Request of type CakemailApiClient::EmailApiEmailContent, as a Hash
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :template (Hash)
    #     * :id (Integer)
    #     * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :encoding (CakemailApiClient::Encoding)
    #   * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :type (CakemailApiClient::SubmitEmailType)
    #   * :markup (Hash{String => Object})
    # @param email [String] Recipient's email address
    # @param list_id [Integer] List ID
    # @param contact_id [Integer] Contact ID.
    # @param tags [Array<String>] List of tags to apply to the email
    # @param tracking [Hash] Tracking options for opens and clicksRequest of type CakemailApiClient::EmailTracking, as a Hash
    #   * :opens (Boolean)
    #   * :clicks_html (Boolean)
    #   * :clicks_text (Boolean)
    # @param additional_headers [Array<Hash>] Custom mail headersRequest of type Array<CakemailApiClient::AdditionalEmailHeader>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param without_list_management [Boolean] If set to true, the email will not be added to the list management system. This
    #  is only available to accounts with dedicated IPs.
    # @param email_attachment [CakemailApiClient::EmailAttachment, Array<CakemailApiClient::EmailAttachment>] One or more file attachments
    # @param attachment [Object]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SubmitEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.submit_email(sender: { id: "id" }, content: { subject: "subject" })
    def submit_email(sender:, content:, account_id: nil, email: nil, list_id: nil, contact_id: nil, tags: nil,
                     tracking: nil, additional_headers: nil, without_list_management: nil, email_attachment: nil, attachment: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            sender: sender,
            content: content,
            email: email,
            list_id: list_id,
            contact_id: contact_id,
            tags: tags,
            tracking: tracking,
            additional_headers: additional_headers,
            without_list_management: without_list_management,
            email_attachment: email_attachment,
            attachment: attachment
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/v2/emails"
        end
        CakemailApiClient::SubmitEmailResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the details and current status of a previously submitted
    #  email, including delivery events, timestamps, and rendered content URL.
    #
    # @param email_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_email(email_id: "email_id")
    def show_email(email_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/v2/emails/#{email_id}"
        end
        CakemailApiClient::GetEmailResponse.from_json(json_object: response.body)
      end
    end

    # Render the HTML content of a submitted email. By default returns the
    #  final rendered version with merge tags replaced. Use `as_submitted`
    #  to see the original content before rendering.
    #
    # @param email_id [String]
    # @param as_submitted [Boolean] Render the original submitted content of the email
    # @param tracking [Boolean] Enable tracking
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_email(email_id: "email_id")
    def render_email(email_id:, as_submitted: nil, tracking: nil, account_id: nil, request_options: nil)
      Async do
        @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "as_submitted": as_submitted,
            "tracking": tracking,
            "account_id": account_id
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/v2/emails/#{email_id}/render"
        end
      end
    end

    # Email Tags are used to group sent emails into a logical group or category.  This
    #  endpoint will return a list of
    #  all the Email Tags that have been created for the account.
    #  To create a tag, specify its name at send time in the `tags` field of the email
    #  object.  If the tag does not exist,
    #  it will be created automatically.
    #  Use the `type` parameter to filter tags from the `emails` or `events` table,
    #  optionally combined with
    #  `start_time`, `end_time`, and a `tags` filter for complex queries.
    #
    # @param type [CakemailApiClient::EmailTagType] Query tags from the `emails` or `events` table. Required when using
    #  `start_time`, `end_time`, or `tags` filters.
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param name [String] Tag name to filter by, with optional operator.
    #  #### Operators:
    #  ==: Exact match (default)
    #  !=: Not equal
    #  ~~: Like (anywhere in the email)
    #  !~: Not like (anywhere in the email)
    # @param tags [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListEmailTagsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_email_tags(name: "tag1~~tag")
    def list_email_tags(type: nil, start_time: nil, end_time: nil, account_id: nil, page: nil, per_page: nil,
                        with_count: nil, name: nil, tags: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "type": type,
            "start_time": start_time,
            "end_time": end_time,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "name": name,
            "tags": tags
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/email-tags"
        end
        CakemailApiClient::ListEmailTagsResponse.from_json(json_object: response.body)
      end
    end

    # List individual Email API activity events (deliveries, opens, clicks,
    #  bounces, etc.). Filterable by time range, log type, tags, and providers.
    #
    # @param log_type [CakemailApiClient::LogTypeV2]
    # @param email_id [String]
    # @param iso_time [Boolean] Convert timestamps to human readable ISO format
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param start_time [Integer] Start time for the report, defaults to 7 days ago.
    # @param end_time [Integer] End time for the report, defaults to the current time.
    # @param tags [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param providers [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `time`
    #  - `submitted_time`
    #  - `type`
    #  - `provider`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailApiLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_email_api_logs
    def get_email_api_logs(log_type: nil, email_id: nil, iso_time: nil, account_id: nil, page: nil, per_page: nil,
                           start_time: nil, end_time: nil, tags: nil, providers: nil, sort: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "log_type": log_type,
            "email_id": email_id,
            "iso_time": iso_time,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "start_time": start_time,
            "end_time": end_time,
            "tags": tags,
            "providers": providers,
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/v2/logs/emails"
        end
        CakemailApiClient::EmailApiLogsResponse.from_json(json_object: response.body)
      end
    end

    # Get a per-email summary of Email API activity, showing each email's
    #  latest status, engagement, and delivery details. Filterable by email
    #  address, status, engagement level, tags, and providers.
    #
    # @param email_id [String]
    # @param engagement [CakemailApiClient::EmailApiSummaryEngagementEnum]
    # @param status [CakemailApiClient::EmailApiSummaryStatus]
    # @param iso_time [Boolean] Convert timestamps to human readable ISO format
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param start_time [Integer] Start time for the report, defaults to 7 days ago.
    # @param end_time [Integer] End time for the report, defaults to the current time.
    # @param tags [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param providers [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `submitted_time`
    # @param email [String] Email address to filter by, with optional operator.
    #  #### Operators:
    #  ==: Exact match (default)
    #  !=: Not equal
    #  ~~: Like (anywhere in the email)
    #  !~: Not like (anywhere in the email)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailApiSummaryResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_email_api_summary(email: "localpart@domain.com")
    def get_email_api_summary(email_id: nil, engagement: nil, status: nil, iso_time: nil, account_id: nil, page: nil,
                              per_page: nil, start_time: nil, end_time: nil, tags: nil, providers: nil, sort: nil, email: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "email_id": email_id,
            "engagement": engagement,
            "status": status,
            "iso_time": iso_time,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "start_time": start_time,
            "end_time": end_time,
            "tags": tags,
            "providers": providers,
            "sort": sort,
            "email": email
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/emails-summary"
        end
        CakemailApiClient::EmailApiSummaryResponse.from_json(json_object: response.body)
      end
    end

    # Generate email statistics for the Email API.
    #  Statistics are aggregated with a minimum granularity of 5 minutes. As a result,
    #  the
    #  returned intervals may extend beyond the requested time range. Intervals are
    #  always
    #  whole, except for the last interval if the requested end time is the current
    #  time.
    #
    # @param interval [CakemailApiClient::IntervalEnum]
    # @param iso_time [Boolean] Convert timestamps to human readable ISO format
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param start_time [Integer] Start time for the report.
    # @param end_time [Integer] End time for the report.
    # @param providers [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param tags [String] ### Recursive Filter Query Language
    #  The filter is a JSON object that represents a recursive query structure. It uses
    #  the logical operators `and`, `or`, `not` and `is` as keys, with the following
    #  types of values:
    #  1. **`object`**: A nested filter object that defines additional conditions.
    #  2. **`string`**: A condition expressed as a single string.
    #  3. **`array`**: An array of strings (conditions) or nested filter objects.
    #  - The `and` and `or` operators accept `object` and `array`
    #  - The `not` operator accepts `object` and `string`
    #  - The `is` operator accepts `object` and `string`
    #  ### Examples
    #  #### 1. Simple condition with a string
    #  ```json
    #  { "is": "condition1" }
    #  ```
    #  #### 2. Array of strings
    #  ```json
    #  { "or": ["condition1", "condition2"] }
    #  ```
    #  #### 3. Nested filter object
    #  ```json
    #  { "not": { "and": ["condition1", "condition2"] } }
    #  ```
    #  #### 4. Complex recursive query
    #  ```json
    #  { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and":
    #  ["condition3", "condition4"] } } ] }
    #  ```
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailApiStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_email_api_stats
    def get_email_api_stats(interval: nil, iso_time: nil, account_id: nil, start_time: nil, end_time: nil,
                            providers: nil, tags: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "interval": interval,
            "iso_time": iso_time,
            "account_id": account_id,
            "start_time": start_time,
            "end_time": end_time,
            "providers": providers,
            "tags": tags
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/v2/reports/emails"
        end
        CakemailApiClient::EmailApiStatsResponse.from_json(json_object: response.body)
      end
    end
  end
end
