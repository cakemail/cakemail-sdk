# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/list_webhooks_response"
require_relative "../types/webhook_event_type"
require_relative "../types/rate_limit_period"
require_relative "../types/create_webhook_response"
require_relative "../types/archive_webhook_response"
require_relative "../types/un_archive_webhook_response"
require_relative "../types/webhook_response"
require_relative "../types/patch_webhook_response"
require "async"

module CakemailApiClient
  class WebhookClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::WebhookClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all webhooks configured for the account, including their event filters and
    #  status.
    #
    # @param with_archived [Boolean]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListWebhooksResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_webhooks
    def list_webhooks(with_archived: nil, account_id: nil, page: nil, per_page: nil, with_count: nil,
                      request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "with_archived": with_archived,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/webhooks"
      end
      CakemailApiClient::ListWebhooksResponse.from_json(json_object: response.body)
    end

    # Create a new webhook. Specify a destination URL and the event types to subscribe
    #  to.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param event [CakemailApiClient::WebhookEventType]
    # @param url [String]
    # @param rate_limit [Integer]
    # @param rate_limit_period [CakemailApiClient::RateLimitPeriod]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateWebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_webhook(event: ACCOUNT_CREATED, url: "url")
    def create_webhook(event:, url:, account_id: nil, rate_limit: nil, rate_limit_period: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          event: event,
          url: url,
          rate_limit: rate_limit,
          rate_limit_period: rate_limit_period
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/webhooks"
      end
      CakemailApiClient::CreateWebhookResponse.from_json(json_object: response.body)
    end

    # Archive a webhook, stopping event delivery. The webhook can be unarchived later.
    #
    # @param webhook_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ArchiveWebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.archive_webhook(webhook_id: "webhook_id")
    def archive_webhook(webhook_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/webhooks/#{webhook_id}/archive"
      end
      CakemailApiClient::ArchiveWebhookResponse.from_json(json_object: response.body)
    end

    # Restore an archived webhook, resuming event delivery.
    #
    # @param webhook_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnArchiveWebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unarchive_webhook(webhook_id: "webhook_id")
    def unarchive_webhook(webhook_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/webhooks/#{webhook_id}/unarchive"
      end
      CakemailApiClient::UnArchiveWebhookResponse.from_json(json_object: response.body)
    end

    # Retrieve the details of a webhook, including its URL, event filters, and
    #  delivery status.
    #
    # @param webhook_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::WebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_webhook(webhook_id: "webhook_id")
    def get_webhook(webhook_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/webhooks/#{webhook_id}"
      end
      CakemailApiClient::WebhookResponse.from_json(json_object: response.body)
    end

    # Update a webhook's URL or event filters.
    #
    # @param webhook_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param url [String]
    # @param rate_limit [Integer]
    # @param rate_limit_period [CakemailApiClient::RateLimitPeriod]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchWebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_webhook(webhook_id: "webhook_id")
    def patch_webhook(webhook_id:, account_id: nil, url: nil, rate_limit: nil, rate_limit_period: nil,
                      request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          url: url,
          rate_limit: rate_limit,
          rate_limit_period: rate_limit_period
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/webhooks/#{webhook_id}"
      end
      CakemailApiClient::PatchWebhookResponse.from_json(json_object: response.body)
    end
  end

  class AsyncWebhookClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncWebhookClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all webhooks configured for the account, including their event filters and
    #  status.
    #
    # @param with_archived [Boolean]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListWebhooksResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_webhooks
    def list_webhooks(with_archived: nil, account_id: nil, page: nil, per_page: nil, with_count: nil,
                      request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "with_archived": with_archived,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/webhooks"
        end
        CakemailApiClient::ListWebhooksResponse.from_json(json_object: response.body)
      end
    end

    # Create a new webhook. Specify a destination URL and the event types to subscribe
    #  to.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param event [CakemailApiClient::WebhookEventType]
    # @param url [String]
    # @param rate_limit [Integer]
    # @param rate_limit_period [CakemailApiClient::RateLimitPeriod]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateWebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_webhook(event: ACCOUNT_CREATED, url: "url")
    def create_webhook(event:, url:, account_id: nil, rate_limit: nil, rate_limit_period: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            event: event,
            url: url,
            rate_limit: rate_limit,
            rate_limit_period: rate_limit_period
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/webhooks"
        end
        CakemailApiClient::CreateWebhookResponse.from_json(json_object: response.body)
      end
    end

    # Archive a webhook, stopping event delivery. The webhook can be unarchived later.
    #
    # @param webhook_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ArchiveWebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.archive_webhook(webhook_id: "webhook_id")
    def archive_webhook(webhook_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/webhooks/#{webhook_id}/archive"
        end
        CakemailApiClient::ArchiveWebhookResponse.from_json(json_object: response.body)
      end
    end

    # Restore an archived webhook, resuming event delivery.
    #
    # @param webhook_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnArchiveWebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unarchive_webhook(webhook_id: "webhook_id")
    def unarchive_webhook(webhook_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/webhooks/#{webhook_id}/unarchive"
        end
        CakemailApiClient::UnArchiveWebhookResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the details of a webhook, including its URL, event filters, and
    #  delivery status.
    #
    # @param webhook_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::WebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_webhook(webhook_id: "webhook_id")
    def get_webhook(webhook_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/webhooks/#{webhook_id}"
        end
        CakemailApiClient::WebhookResponse.from_json(json_object: response.body)
      end
    end

    # Update a webhook's URL or event filters.
    #
    # @param webhook_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param url [String]
    # @param rate_limit [Integer]
    # @param rate_limit_period [CakemailApiClient::RateLimitPeriod]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchWebhookResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_webhook(webhook_id: "webhook_id")
    def patch_webhook(webhook_id:, account_id: nil, url: nil, rate_limit: nil, rate_limit_period: nil,
                      request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            url: url,
            rate_limit: rate_limit,
            rate_limit_period: rate_limit_period
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/webhooks/#{webhook_id}"
        end
        CakemailApiClient::PatchWebhookResponse.from_json(json_object: response.body)
      end
    end
  end
end
