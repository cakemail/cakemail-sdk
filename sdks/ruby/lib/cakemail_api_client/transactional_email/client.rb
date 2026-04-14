# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/email_tracking"
require_relative "../types/sender_and_name"
require_relative "../types/additional_email_header"
require_relative "types/transactional_attachment"
require_relative "../types/email_content"
require_relative "../types/send_email_response"
require_relative "../types/email_stats_response"
require_relative "../types/log_type"
require_relative "../types/email_logs_response"
require_relative "../types/list_email_group_ids_response"
require_relative "../types/patch_email_group_id_response"
require_relative "../types/list_transactional_email_template_response"
require_relative "../types/sender"
require_relative "types/content"
require_relative "../types/transactional_email_template_tracking"
require_relative "../types/create_transactional_email_template_response"
require_relative "../types/show_transactional_email_template_response"
require_relative "../types/delete_transactional_email_template_response"
require_relative "../types/update_transactional_email_template_response"
require_relative "types/root"
require_relative "types/send_transactional_email_response"
require_relative "../types/send_test_transactional_email_template_response"
require_relative "../types/custom_attribute"
require "async"

module CakemailApiClient
  class TransactionalEmailClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::TransactionalEmailClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String] Recipient's email address
    # @param group_id [Integer] Allows the grouping multiple transactional emails for analytics
    # @param tracking [Hash] Tracking options for opens and clicksRequest of type CakemailApiClient::EmailTracking, as a Hash
    #   * :opens (Boolean)
    #   * :clicks_html (Boolean)
    #   * :clicks_text (Boolean)
    # @param sender [Hash] Sender name and email addressRequest of type CakemailApiClient::SenderAndName, as a Hash
    #   * :id (String)
    #   * :name (String)
    # @param additional_headers [Array<Hash>] Custom mail headersRequest of type Array<CakemailApiClient::AdditionalEmailHeader>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param attachment [CakemailApiClient::EmailAttachment, Array<CakemailApiClient::EmailAttachment>] One or more file attachments
    # @param content [Hash] Email content (subject, HTML, text, or template)Request of type CakemailApiClient::EmailContent, as a Hash
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :template (Hash)
    #     * :id (Integer)
    #     * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :encoding (CakemailApiClient::Encoding)
    #   * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    # @param queue [Integer] Queue ID
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_email(
    #    email: "email",
    #    sender: { id: "id" },
    #    content: { subject: "subject" }
    #  )
    def send_email(email:, sender:, content:, account_id: nil, group_id: nil, tracking: nil, additional_headers: nil,
                   attachment: nil, queue: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          email: email,
          group_id: group_id,
          tracking: tracking,
          sender: sender,
          additional_headers: additional_headers,
          attachment: attachment,
          content: content,
          queue: queue
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/emails"
      end
      CakemailApiClient::SendEmailResponse.from_json(json_object: response.body)
    end

    # Get aggregated email statistics for the legacy email system, including
    #  send counts, opens, clicks, and bounces over a time period.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param start_time [Integer] Start time for the report.
    # @param end_time [Integer] End time for the report.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_emails_stats(start_time: 1, end_time: 1)
    def get_emails_stats(start_time:, end_time:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "start_time": start_time,
          "end_time": end_time
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/emails"
      end
      CakemailApiClient::EmailStatsResponse.from_json(json_object: response.body)
    end

    # @param log_type [CakemailApiClient::LogType]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param start_time [Integer] Start time for the report.
    # @param end_time [Integer] End time for the report.
    # @param filter [String] Valid Terms:
    #  - `group_id`
    #  - `email`
    #  - `email_id`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_email_logs(log_type: BOUNCE)
    def get_email_logs(log_type:, account_id: nil, page: nil, per_page: nil, with_count: nil, start_time: nil,
                       end_time: nil, filter: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "log_type": log_type,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "start_time": start_time,
          "end_time": end_time,
          "filter": filter
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/emails"
      end
      CakemailApiClient::EmailLogsResponse.from_json(json_object: response.body)
    end

    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListEmailGroupIdsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_email_group_ids
    def list_email_group_ids(account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/email-group-ids"
      end
      CakemailApiClient::ListEmailGroupIdsResponse.from_json(json_object: response.body)
    end

    # @param group_id [Integer] The ID of the group to edit
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param description [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchEmailGroupIdResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_email_group_id(group_id: 1, description: "description")
    def patch_email_group_id(group_id:, description:, account_id: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), description: description }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/email-group-ids/#{group_id}"
      end
      CakemailApiClient::PatchEmailGroupIdResponse.from_json(json_object: response.body)
    end

    # List Transactional Email Templates
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_transactional_email_templates(list_id: 1)
    def list_transactional_email_templates(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
                                           request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates"
      end
      CakemailApiClient::ListTransactionalEmailTemplateResponse.from_json(json_object: response.body)
    end

    # Create a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param sender [Hash] Request of type CakemailApiClient::Sender, as a Hash
    #   * :id (String)
    # @param reply_to [String]
    # @param cc [Array<String>]
    # @param content [CakemailApiClient::UpdateTransactionalEmailTemplateTemplateContent, CakemailApiClient::UpdateTransactionalEmailFromTemplate]
    # @param tracking [Hash] Request of type CakemailApiClient::TransactionalEmailTemplateTracking, as a Hash
    #   * :additional_params (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_transactional_email_template(
    #    list_id: 1,
    #    name: "name",
    #    sender: { id: "id" },
    #    content: { type: CUSTOM, subject: "subject" }
    #  )
    def create_transactional_email_template(list_id:, name:, sender:, content:, account_id: nil, reply_to: nil,
                                            cc: nil, tracking: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          sender: sender,
          reply_to: reply_to,
          cc: cc,
          content: content,
          tracking: tracking
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates"
      end
      CakemailApiClient::CreateTransactionalEmailTemplateResponse.from_json(json_object: response.body)
    end

    # Show a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ShowTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_transactional_email_template(list_id: 1, transactional_email_template_id: 1)
    def show_transactional_email_template(list_id:, transactional_email_template_id:, account_id: nil,
                                          request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}"
      end
      CakemailApiClient::ShowTransactionalEmailTemplateResponse.from_json(json_object: response.body)
    end

    # Delete a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_transactional_email_template(list_id: 1, transactional_email_template_id: 1)
    def delete_transactional_email_template(list_id:, transactional_email_template_id:, account_id: nil,
                                            request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}"
      end
      CakemailApiClient::DeleteTransactionalEmailTemplateResponse.from_json(json_object: response.body)
    end

    # Update a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param sender [Hash] Request of type CakemailApiClient::Sender, as a Hash
    #   * :id (String)
    # @param reply_to [String]
    # @param cc [Array<String>]
    # @param content [CakemailApiClient::UpdateTransactionalEmailTemplateTemplateContent, CakemailApiClient::UpdateTransactionalEmailFromTemplate]
    # @param tracking [Hash] Request of type CakemailApiClient::TransactionalEmailTemplateTracking, as a Hash
    #   * :additional_params (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UpdateTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.update_transactional_email_template(list_id: 1, transactional_email_template_id: 1)
    def update_transactional_email_template(list_id:, transactional_email_template_id:, account_id: nil, name: nil,
                                            sender: nil, reply_to: nil, cc: nil, content: nil, tracking: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          sender: sender,
          reply_to: reply_to,
          cc: cc,
          content: content,
          tracking: tracking
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}"
      end
      CakemailApiClient::UpdateTransactionalEmailTemplateResponse.from_json(json_object: response.body)
    end

    # Send a Transactional Email from a Template to a single contact in the list.
    #  If you need to send to multiple contacts at once, you should use the Campaigns
    #  API, which are designed for
    #  bulk sending.
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer]
    # @param request [CakemailApiClient::SendTransactionalEmailToContactId, CakemailApiClient::SendTransactionalEmailToAddress]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendTransactionalEmailTemplateResponse, CakemailApiClient::TransactionalEmailSendResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_transactional_email(
    #    list_id: 1,
    #    transactional_email_template_id: 1,
    #    request: { contact_id: 1 }
    #  )
    def send_transactional_email(list_id:, transactional_email_template_id:, request:, account_id: nil,
                                 request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}/send"
      end
      CakemailApiClient::TransactionalEmail::SendTransactionalEmailResponse.from_json(json_object: response.body)
    end

    # Send a Test Transactional Email from a Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendTestTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_test_transactional_email(
    #    list_id: 1,
    #    transactional_email_template_id: 1,
    #    email: "email"
    #  )
    def send_test_transactional_email(list_id:, transactional_email_template_id:, email:, account_id: nil,
                                      request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), email: email }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}/send-test"
      end
      CakemailApiClient::SendTestTransactionalEmailTemplateResponse.from_json(json_object: response.body)
    end

    # Render a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer]
    # @param contact_id [Integer]
    # @param custom_attributes [Array<Hash>] Request of type Array<CakemailApiClient::CustomAttribute>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_transactional_email_template(
    #    list_id: 1,
    #    transactional_email_template_id: 1,
    #    contact_id: 1
    #  )
    def render_transactional_email_template(list_id:, transactional_email_template_id:, contact_id:, account_id: nil,
                                            custom_attributes: nil, request_options: nil)
      @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          contact_id: contact_id,
          custom_attributes: custom_attributes
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}/render"
      end
    end
  end

  class AsyncTransactionalEmailClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncTransactionalEmailClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String] Recipient's email address
    # @param group_id [Integer] Allows the grouping multiple transactional emails for analytics
    # @param tracking [Hash] Tracking options for opens and clicksRequest of type CakemailApiClient::EmailTracking, as a Hash
    #   * :opens (Boolean)
    #   * :clicks_html (Boolean)
    #   * :clicks_text (Boolean)
    # @param sender [Hash] Sender name and email addressRequest of type CakemailApiClient::SenderAndName, as a Hash
    #   * :id (String)
    #   * :name (String)
    # @param additional_headers [Array<Hash>] Custom mail headersRequest of type Array<CakemailApiClient::AdditionalEmailHeader>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param attachment [CakemailApiClient::EmailAttachment, Array<CakemailApiClient::EmailAttachment>] One or more file attachments
    # @param content [Hash] Email content (subject, HTML, text, or template)Request of type CakemailApiClient::EmailContent, as a Hash
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :template (Hash)
    #     * :id (Integer)
    #     * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :encoding (CakemailApiClient::Encoding)
    #   * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    # @param queue [Integer] Queue ID
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_email(
    #    email: "email",
    #    sender: { id: "id" },
    #    content: { subject: "subject" }
    #  )
    def send_email(email:, sender:, content:, account_id: nil, group_id: nil, tracking: nil, additional_headers: nil,
                   attachment: nil, queue: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            email: email,
            group_id: group_id,
            tracking: tracking,
            sender: sender,
            additional_headers: additional_headers,
            attachment: attachment,
            content: content,
            queue: queue
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/emails"
        end
        CakemailApiClient::SendEmailResponse.from_json(json_object: response.body)
      end
    end

    # Get aggregated email statistics for the legacy email system, including
    #  send counts, opens, clicks, and bounces over a time period.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param start_time [Integer] Start time for the report.
    # @param end_time [Integer] End time for the report.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_emails_stats(start_time: 1, end_time: 1)
    def get_emails_stats(start_time:, end_time:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "start_time": start_time,
            "end_time": end_time
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/emails"
        end
        CakemailApiClient::EmailStatsResponse.from_json(json_object: response.body)
      end
    end

    # @param log_type [CakemailApiClient::LogType]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param start_time [Integer] Start time for the report.
    # @param end_time [Integer] End time for the report.
    # @param filter [String] Valid Terms:
    #  - `group_id`
    #  - `email`
    #  - `email_id`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EmailLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_email_logs(log_type: BOUNCE)
    def get_email_logs(log_type:, account_id: nil, page: nil, per_page: nil, with_count: nil, start_time: nil,
                       end_time: nil, filter: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "log_type": log_type,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "start_time": start_time,
            "end_time": end_time,
            "filter": filter
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/emails"
        end
        CakemailApiClient::EmailLogsResponse.from_json(json_object: response.body)
      end
    end

    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListEmailGroupIdsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_email_group_ids
    def list_email_group_ids(account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/email-group-ids"
        end
        CakemailApiClient::ListEmailGroupIdsResponse.from_json(json_object: response.body)
      end
    end

    # @param group_id [Integer] The ID of the group to edit
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param description [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchEmailGroupIdResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_email_group_id(group_id: 1, description: "description")
    def patch_email_group_id(group_id:, description:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), description: description }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/email-group-ids/#{group_id}"
        end
        CakemailApiClient::PatchEmailGroupIdResponse.from_json(json_object: response.body)
      end
    end

    # List Transactional Email Templates
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_transactional_email_templates(list_id: 1)
    def list_transactional_email_templates(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
                                           request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates"
        end
        CakemailApiClient::ListTransactionalEmailTemplateResponse.from_json(json_object: response.body)
      end
    end

    # Create a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param sender [Hash] Request of type CakemailApiClient::Sender, as a Hash
    #   * :id (String)
    # @param reply_to [String]
    # @param cc [Array<String>]
    # @param content [CakemailApiClient::UpdateTransactionalEmailTemplateTemplateContent, CakemailApiClient::UpdateTransactionalEmailFromTemplate]
    # @param tracking [Hash] Request of type CakemailApiClient::TransactionalEmailTemplateTracking, as a Hash
    #   * :additional_params (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_transactional_email_template(
    #    list_id: 1,
    #    name: "name",
    #    sender: { id: "id" },
    #    content: { type: CUSTOM, subject: "subject" }
    #  )
    def create_transactional_email_template(list_id:, name:, sender:, content:, account_id: nil, reply_to: nil,
                                            cc: nil, tracking: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            sender: sender,
            reply_to: reply_to,
            cc: cc,
            content: content,
            tracking: tracking
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates"
        end
        CakemailApiClient::CreateTransactionalEmailTemplateResponse.from_json(json_object: response.body)
      end
    end

    # Show a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ShowTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_transactional_email_template(list_id: 1, transactional_email_template_id: 1)
    def show_transactional_email_template(list_id:, transactional_email_template_id:, account_id: nil,
                                          request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}"
        end
        CakemailApiClient::ShowTransactionalEmailTemplateResponse.from_json(json_object: response.body)
      end
    end

    # Delete a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_transactional_email_template(list_id: 1, transactional_email_template_id: 1)
    def delete_transactional_email_template(list_id:, transactional_email_template_id:, account_id: nil,
                                            request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}"
        end
        CakemailApiClient::DeleteTransactionalEmailTemplateResponse.from_json(json_object: response.body)
      end
    end

    # Update a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param sender [Hash] Request of type CakemailApiClient::Sender, as a Hash
    #   * :id (String)
    # @param reply_to [String]
    # @param cc [Array<String>]
    # @param content [CakemailApiClient::UpdateTransactionalEmailTemplateTemplateContent, CakemailApiClient::UpdateTransactionalEmailFromTemplate]
    # @param tracking [Hash] Request of type CakemailApiClient::TransactionalEmailTemplateTracking, as a Hash
    #   * :additional_params (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UpdateTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.update_transactional_email_template(list_id: 1, transactional_email_template_id: 1)
    def update_transactional_email_template(list_id:, transactional_email_template_id:, account_id: nil, name: nil,
                                            sender: nil, reply_to: nil, cc: nil, content: nil, tracking: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            sender: sender,
            reply_to: reply_to,
            cc: cc,
            content: content,
            tracking: tracking
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}"
        end
        CakemailApiClient::UpdateTransactionalEmailTemplateResponse.from_json(json_object: response.body)
      end
    end

    # Send a Transactional Email from a Template to a single contact in the list.
    #  If you need to send to multiple contacts at once, you should use the Campaigns
    #  API, which are designed for
    #  bulk sending.
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer]
    # @param request [CakemailApiClient::SendTransactionalEmailToContactId, CakemailApiClient::SendTransactionalEmailToAddress]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendTransactionalEmailTemplateResponse, CakemailApiClient::TransactionalEmailSendResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_transactional_email(
    #    list_id: 1,
    #    transactional_email_template_id: 1,
    #    request: { contact_id: 1 }
    #  )
    def send_transactional_email(list_id:, transactional_email_template_id:, request:, account_id: nil,
                                 request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}/send"
        end
        CakemailApiClient::TransactionalEmail::SendTransactionalEmailResponse.from_json(json_object: response.body)
      end
    end

    # Send a Test Transactional Email from a Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendTestTransactionalEmailTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_test_transactional_email(
    #    list_id: 1,
    #    transactional_email_template_id: 1,
    #    email: "email"
    #  )
    def send_test_transactional_email(list_id:, transactional_email_template_id:, email:, account_id: nil,
                                      request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), email: email }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}/send-test"
        end
        CakemailApiClient::SendTestTransactionalEmailTemplateResponse.from_json(json_object: response.body)
      end
    end

    # Render a Transactional Email Template
    #
    # @param list_id [Integer]
    # @param transactional_email_template_id [Integer]
    # @param account_id [Integer]
    # @param contact_id [Integer]
    # @param custom_attributes [Array<Hash>] Request of type Array<CakemailApiClient::CustomAttribute>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_transactional_email_template(
    #    list_id: 1,
    #    transactional_email_template_id: 1,
    #    contact_id: 1
    #  )
    def render_transactional_email_template(list_id:, transactional_email_template_id:, contact_id:, account_id: nil,
                                            custom_attributes: nil, request_options: nil)
      Async do
        @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            contact_id: contact_id,
            custom_attributes: custom_attributes
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/transactional-email-templates/#{transactional_email_template_id}/render"
        end
      end
    end
  end
end
