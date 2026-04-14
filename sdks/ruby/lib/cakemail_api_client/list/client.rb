# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/lists_response"
require_relative "../types/sender"
require_relative "../types/languages"
require_relative "../types/redirections"
require_relative "../types/webhook"
require_relative "../types/create_list_response"
require_relative "../types/list_response"
require_relative "../types/delete_list_response"
require_relative "../types/patch_list_response"
require_relative "../types/accept_list_policy_response"
require_relative "../types/archive_list_response"
require_relative "../types/enable_subscription_form_endpoint_response"
require_relative "../types/disable_subscription_form_endpoint_response"
require_relative "../types/list_subscription_form_endpoint_response"
require_relative "../types/create_subscription_form_endpoint_response"
require_relative "../types/show_subscription_form_endpoint_response"
require_relative "../types/delete_subscription_form_endpoint_response"
require_relative "../types/patch_subscription_form_endpoint_response"
require "async"

module CakemailApiClient
  class ListClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::ListClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all contact lists in the account. Results can be filtered by name
    #  and status, and sorted by name or creation date.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `name`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `created_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.lists
    def lists(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, sort: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "filter": filter,
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists"
      end
      CakemailApiClient::ListsResponse.from_json(json_object: response.body)
    end

    # Create a new contact list. A default sender must be specified — this is
    #  the sender identity used for campaigns sent to this list. Lists are
    #  created with double opt-in enabled by default.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] List Name
    # @param default_sender [Hash] Request of type CakemailApiClient::Sender, as a Hash
    #   * :id (String)
    # @param language [CakemailApiClient::Languages]
    # @param redirections [Hash] Request of type CakemailApiClient::Redirections, as a Hash
    #   * :after_opt_in (String)
    #   * :after_double_opt_in (String)
    #   * :after_opt_out (String)
    # @param webhook [Hash] Request of type CakemailApiClient::Webhook, as a Hash
    #   * :id (String)
    #   * :status (CakemailApiClient::WebhookStatus)
    #   * :event (CakemailApiClient::EventType)
    #   * :url (String)
    #   * :archived_at (Integer)
    #   * :rate_limit (Integer)
    #   * :rate_limit_period (CakemailApiClient::RateLimitPeriod)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_list(name: "name", default_sender: { id: "id" })
    def create_list(name:, default_sender:, account_id: nil, language: nil, redirections: nil, webhook: nil,
                    request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          default_sender: default_sender,
          language: language,
          redirections: redirections,
          webhook: webhook
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists"
      end
      CakemailApiClient::CreateListResponse.from_json(json_object: response.body)
    end

    # Retrieve the full details of a list, including its name, language,
    #  default sender, redirect URLs, webhook configuration, and pages.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_list(list_id: 1)
    def get_list(list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}"
      end
      CakemailApiClient::ListResponse.from_json(json_object: response.body)
    end

    # Permanently delete a list and all its contacts. This action cannot
    #  be undone. To preserve the data, archive the list instead.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_list(list_id: 1)
    def delete_list(list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}"
      end
      CakemailApiClient::DeleteListResponse.from_json(json_object: response.body)
    end

    # Update a list's settings. All fields are optional — only provided fields
    #  are updated. Can change the name, default sender, language, redirect
    #  URLs, and webhook configuration.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param default_sender [Hash] Request of type CakemailApiClient::Sender, as a Hash
    #   * :id (String)
    # @param language [CakemailApiClient::Languages]
    # @param redirections [Hash] Request of type CakemailApiClient::Redirections, as a Hash
    #   * :after_opt_in (String)
    #   * :after_double_opt_in (String)
    #   * :after_opt_out (String)
    # @param webhook [Hash] Request of type CakemailApiClient::Webhook, as a Hash
    #   * :id (String)
    #   * :status (CakemailApiClient::WebhookStatus)
    #   * :event (CakemailApiClient::EventType)
    #   * :url (String)
    #   * :archived_at (Integer)
    #   * :rate_limit (Integer)
    #   * :rate_limit_period (CakemailApiClient::RateLimitPeriod)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_list(list_id: 1)
    def patch_list(list_id:, account_id: nil, name: nil, default_sender: nil, language: nil, redirections: nil,
                   webhook: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          default_sender: default_sender,
          language: language,
          redirections: redirections,
          webhook: webhook
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}"
      end
      CakemailApiClient::PatchListResponse.from_json(json_object: response.body)
    end

    # Accept the anti-spam policy for a list. This acknowledgement is required
    #  before the list can be used for sending campaigns.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AcceptListPolicyResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.accept_list_policy(list_id: 1)
    def accept_list_policy(list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/accept-policy"
      end
      CakemailApiClient::AcceptListPolicyResponse.from_json(json_object: response.body)
    end

    # Archive a list, making it inactive. Archived lists retain their contacts
    #  and data but cannot be used for sending campaigns.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ArchiveListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.archive_list(list_id: 1)
    def archive_list(list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/archive"
      end
      CakemailApiClient::ArchiveListResponse.from_json(json_object: response.body)
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EnableSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.enable_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def enable_subscription_form_endpoint(form_id:, list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}/enable"
      end
      CakemailApiClient::EnableSubscriptionFormEndpointResponse.from_json(json_object: response.body)
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DisableSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.disable_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def disable_subscription_form_endpoint(form_id:, list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}/disable"
      end
      CakemailApiClient::DisableSubscriptionFormEndpointResponse.from_json(json_object: response.body)
    end

    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.subscription_form_endpoints(list_id: 1)
    def subscription_form_endpoints(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/forms"
      end
      CakemailApiClient::ListSubscriptionFormEndpointResponse.from_json(json_object: response.body)
    end

    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param domain [String] domain name hosting the form
    # @param name [String] Name of the form
    # @param double_opt_in [Boolean] Whether to use double opt in
    # @param secret [String] Google reCaptcha secret key
    # @param post_redirect_url [String] Instead of the usual API reply, redirect to this URL when submitting the form.
    # @param double_opt_in_redirect_url [String] Redirect to this URL after the double opt in callback.
    # @param async_processing [Boolean] Whether to process the form submission asynchronously.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_subscription_form_endpoint(list_id: 1)
    def create_subscription_form_endpoint(list_id:, account_id: nil, domain: nil, name: nil, double_opt_in: nil,
                                          secret: nil, post_redirect_url: nil, double_opt_in_redirect_url: nil, async_processing: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          domain: domain,
          name: name,
          double_opt_in: double_opt_in,
          secret: secret,
          post_redirect_url: post_redirect_url,
          double_opt_in_redirect_url: double_opt_in_redirect_url,
          async_processing: async_processing
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/forms"
      end
      CakemailApiClient::CreateSubscriptionFormEndpointResponse.from_json(json_object: response.body)
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ShowSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def show_subscription_form_endpoint(form_id:, list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}"
      end
      CakemailApiClient::ShowSubscriptionFormEndpointResponse.from_json(json_object: response.body)
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def delete_subscription_form_endpoint(form_id:, list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}"
      end
      CakemailApiClient::DeleteSubscriptionFormEndpointResponse.from_json(json_object: response.body)
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param domain [String] domain name hosting the form
    # @param name [String] Name of the form
    # @param double_opt_in [Boolean] Whether to use double opt in
    # @param secret [String] Google reCaptcha secret key
    # @param post_redirect_url [String] Instead of the usual API reply, redirect to this URL when submitting the form.
    # @param double_opt_in_redirect_url [String] Redirect to this URL after the double opt in callback.
    # @param async_processing [Boolean] Whether to process the form submission asynchronously.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def patch_subscription_form_endpoint(form_id:, list_id:, account_id: nil, domain: nil, name: nil,
                                         double_opt_in: nil, secret: nil, post_redirect_url: nil, double_opt_in_redirect_url: nil, async_processing: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          domain: domain,
          name: name,
          double_opt_in: double_opt_in,
          secret: secret,
          post_redirect_url: post_redirect_url,
          double_opt_in_redirect_url: double_opt_in_redirect_url,
          async_processing: async_processing
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}"
      end
      CakemailApiClient::PatchSubscriptionFormEndpointResponse.from_json(json_object: response.body)
    end
  end

  class AsyncListClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncListClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all contact lists in the account. Results can be filtered by name
    #  and status, and sorted by name or creation date.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `name`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `created_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.lists
    def lists(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, sort: nil, request_options: nil)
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
            "with_count": with_count,
            "filter": filter,
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists"
        end
        CakemailApiClient::ListsResponse.from_json(json_object: response.body)
      end
    end

    # Create a new contact list. A default sender must be specified — this is
    #  the sender identity used for campaigns sent to this list. Lists are
    #  created with double opt-in enabled by default.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] List Name
    # @param default_sender [Hash] Request of type CakemailApiClient::Sender, as a Hash
    #   * :id (String)
    # @param language [CakemailApiClient::Languages]
    # @param redirections [Hash] Request of type CakemailApiClient::Redirections, as a Hash
    #   * :after_opt_in (String)
    #   * :after_double_opt_in (String)
    #   * :after_opt_out (String)
    # @param webhook [Hash] Request of type CakemailApiClient::Webhook, as a Hash
    #   * :id (String)
    #   * :status (CakemailApiClient::WebhookStatus)
    #   * :event (CakemailApiClient::EventType)
    #   * :url (String)
    #   * :archived_at (Integer)
    #   * :rate_limit (Integer)
    #   * :rate_limit_period (CakemailApiClient::RateLimitPeriod)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_list(name: "name", default_sender: { id: "id" })
    def create_list(name:, default_sender:, account_id: nil, language: nil, redirections: nil, webhook: nil,
                    request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            default_sender: default_sender,
            language: language,
            redirections: redirections,
            webhook: webhook
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists"
        end
        CakemailApiClient::CreateListResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the full details of a list, including its name, language,
    #  default sender, redirect URLs, webhook configuration, and pages.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_list(list_id: 1)
    def get_list(list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}"
        end
        CakemailApiClient::ListResponse.from_json(json_object: response.body)
      end
    end

    # Permanently delete a list and all its contacts. This action cannot
    #  be undone. To preserve the data, archive the list instead.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_list(list_id: 1)
    def delete_list(list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}"
        end
        CakemailApiClient::DeleteListResponse.from_json(json_object: response.body)
      end
    end

    # Update a list's settings. All fields are optional — only provided fields
    #  are updated. Can change the name, default sender, language, redirect
    #  URLs, and webhook configuration.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param default_sender [Hash] Request of type CakemailApiClient::Sender, as a Hash
    #   * :id (String)
    # @param language [CakemailApiClient::Languages]
    # @param redirections [Hash] Request of type CakemailApiClient::Redirections, as a Hash
    #   * :after_opt_in (String)
    #   * :after_double_opt_in (String)
    #   * :after_opt_out (String)
    # @param webhook [Hash] Request of type CakemailApiClient::Webhook, as a Hash
    #   * :id (String)
    #   * :status (CakemailApiClient::WebhookStatus)
    #   * :event (CakemailApiClient::EventType)
    #   * :url (String)
    #   * :archived_at (Integer)
    #   * :rate_limit (Integer)
    #   * :rate_limit_period (CakemailApiClient::RateLimitPeriod)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_list(list_id: 1)
    def patch_list(list_id:, account_id: nil, name: nil, default_sender: nil, language: nil, redirections: nil,
                   webhook: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            default_sender: default_sender,
            language: language,
            redirections: redirections,
            webhook: webhook
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}"
        end
        CakemailApiClient::PatchListResponse.from_json(json_object: response.body)
      end
    end

    # Accept the anti-spam policy for a list. This acknowledgement is required
    #  before the list can be used for sending campaigns.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AcceptListPolicyResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.accept_list_policy(list_id: 1)
    def accept_list_policy(list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/accept-policy"
        end
        CakemailApiClient::AcceptListPolicyResponse.from_json(json_object: response.body)
      end
    end

    # Archive a list, making it inactive. Archived lists retain their contacts
    #  and data but cannot be used for sending campaigns.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ArchiveListResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.archive_list(list_id: 1)
    def archive_list(list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/archive"
        end
        CakemailApiClient::ArchiveListResponse.from_json(json_object: response.body)
      end
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EnableSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.enable_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def enable_subscription_form_endpoint(form_id:, list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}/enable"
        end
        CakemailApiClient::EnableSubscriptionFormEndpointResponse.from_json(json_object: response.body)
      end
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DisableSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.disable_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def disable_subscription_form_endpoint(form_id:, list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}/disable"
        end
        CakemailApiClient::DisableSubscriptionFormEndpointResponse.from_json(json_object: response.body)
      end
    end

    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.subscription_form_endpoints(list_id: 1)
    def subscription_form_endpoints(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/forms"
        end
        CakemailApiClient::ListSubscriptionFormEndpointResponse.from_json(json_object: response.body)
      end
    end

    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param domain [String] domain name hosting the form
    # @param name [String] Name of the form
    # @param double_opt_in [Boolean] Whether to use double opt in
    # @param secret [String] Google reCaptcha secret key
    # @param post_redirect_url [String] Instead of the usual API reply, redirect to this URL when submitting the form.
    # @param double_opt_in_redirect_url [String] Redirect to this URL after the double opt in callback.
    # @param async_processing [Boolean] Whether to process the form submission asynchronously.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_subscription_form_endpoint(list_id: 1)
    def create_subscription_form_endpoint(list_id:, account_id: nil, domain: nil, name: nil, double_opt_in: nil,
                                          secret: nil, post_redirect_url: nil, double_opt_in_redirect_url: nil, async_processing: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            domain: domain,
            name: name,
            double_opt_in: double_opt_in,
            secret: secret,
            post_redirect_url: post_redirect_url,
            double_opt_in_redirect_url: double_opt_in_redirect_url,
            async_processing: async_processing
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/forms"
        end
        CakemailApiClient::CreateSubscriptionFormEndpointResponse.from_json(json_object: response.body)
      end
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ShowSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def show_subscription_form_endpoint(form_id:, list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}"
        end
        CakemailApiClient::ShowSubscriptionFormEndpointResponse.from_json(json_object: response.body)
      end
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def delete_subscription_form_endpoint(form_id:, list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}"
        end
        CakemailApiClient::DeleteSubscriptionFormEndpointResponse.from_json(json_object: response.body)
      end
    end

    # @param form_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param domain [String] domain name hosting the form
    # @param name [String] Name of the form
    # @param double_opt_in [Boolean] Whether to use double opt in
    # @param secret [String] Google reCaptcha secret key
    # @param post_redirect_url [String] Instead of the usual API reply, redirect to this URL when submitting the form.
    # @param double_opt_in_redirect_url [String] Redirect to this URL after the double opt in callback.
    # @param async_processing [Boolean] Whether to process the form submission asynchronously.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchSubscriptionFormEndpointResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_subscription_form_endpoint(form_id: "form_id", list_id: 1)
    def patch_subscription_form_endpoint(form_id:, list_id:, account_id: nil, domain: nil, name: nil,
                                         double_opt_in: nil, secret: nil, post_redirect_url: nil, double_opt_in_redirect_url: nil, async_processing: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            domain: domain,
            name: name,
            double_opt_in: double_opt_in,
            secret: secret,
            post_redirect_url: post_redirect_url,
            double_opt_in_redirect_url: double_opt_in_redirect_url,
            async_processing: async_processing
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{form_id}/forms/#{list_id}"
        end
        CakemailApiClient::PatchSubscriptionFormEndpointResponse.from_json(json_object: response.body)
      end
    end
  end
end
