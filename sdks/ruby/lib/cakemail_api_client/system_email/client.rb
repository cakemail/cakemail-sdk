# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/system_emails_response"
require_relative "../types/system_emails_templates"
require_relative "../types/put_system_emails_response"
require "async"

module CakemailApiClient
  class SystemEmailClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::SystemEmailClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Show system emails configuration
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SystemEmailsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_system_emails
    def show_system_emails(account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/system-emails"
      end
      CakemailApiClient::SystemEmailsResponse.from_json(json_object: response.body)
    end

    # Set system emails configuration
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::SystemEmailsTemplates, as a Hash
    #   * :account_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :user_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :sender_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :password_reset (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :contact_double_opt_in (Array<CakemailApiClient::SystemEmailTemplate>)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PutSystemEmailsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.set_system_emails(request: {  })
    def set_system_emails(request:, account_id: nil, request_options: nil)
      response = @request_client.conn.put do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/system-emails"
      end
      CakemailApiClient::PutSystemEmailsResponse.from_json(json_object: response.body)
    end

    # Partially update system emails configuration
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::SystemEmailsTemplates, as a Hash
    #   * :account_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :user_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :sender_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :password_reset (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :contact_double_opt_in (Array<CakemailApiClient::SystemEmailTemplate>)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PutSystemEmailsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_system_emails(request: {  })
    def patch_system_emails(request:, account_id: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/system-emails"
      end
      CakemailApiClient::PutSystemEmailsResponse.from_json(json_object: response.body)
    end
  end

  class AsyncSystemEmailClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncSystemEmailClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Show system emails configuration
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SystemEmailsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_system_emails
    def show_system_emails(account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/system-emails"
        end
        CakemailApiClient::SystemEmailsResponse.from_json(json_object: response.body)
      end
    end

    # Set system emails configuration
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::SystemEmailsTemplates, as a Hash
    #   * :account_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :user_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :sender_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :password_reset (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :contact_double_opt_in (Array<CakemailApiClient::SystemEmailTemplate>)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PutSystemEmailsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.set_system_emails(request: {  })
    def set_system_emails(request:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.put do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/system-emails"
        end
        CakemailApiClient::PutSystemEmailsResponse.from_json(json_object: response.body)
      end
    end

    # Partially update system emails configuration
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::SystemEmailsTemplates, as a Hash
    #   * :account_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :user_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :sender_confirm (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :password_reset (Array<CakemailApiClient::SystemEmailTemplate>)
    #   * :contact_double_opt_in (Array<CakemailApiClient::SystemEmailTemplate>)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PutSystemEmailsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_system_emails(request: {  })
    def patch_system_emails(request:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/system-emails"
        end
        CakemailApiClient::PutSystemEmailsResponse.from_json(json_object: response.body)
      end
    end
  end
end
