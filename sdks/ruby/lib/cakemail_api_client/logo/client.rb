# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/upload_logo_response"
require_relative "../types/delete_logo_response"
require "async"

module CakemailApiClient
  class LogoClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::LogoClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Upload a new account logo. The logo must be provided as a base64-encoded data
    #  URI.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param file [String] Data URI scheme, base64 encoded
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UploadLogoResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.upload_default_logo(file: "file")
    def upload_default_logo(file:, account_id: nil, request_options: nil)
      response = @request_client.conn.put do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), file: file }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/logos/default"
      end
      CakemailApiClient::UploadLogoResponse.from_json(json_object: response.body)
    end

    # Delete the account logo.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteLogoResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_default_logo
    def delete_default_logo(account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/logos/default"
      end
      CakemailApiClient::DeleteLogoResponse.from_json(json_object: response.body)
    end
  end

  class AsyncLogoClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncLogoClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Upload a new account logo. The logo must be provided as a base64-encoded data
    #  URI.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param file [String] Data URI scheme, base64 encoded
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UploadLogoResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.upload_default_logo(file: "file")
    def upload_default_logo(file:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.put do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), file: file }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/logos/default"
        end
        CakemailApiClient::UploadLogoResponse.from_json(json_object: response.body)
      end
    end

    # Delete the account logo.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteLogoResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_default_logo
    def delete_default_logo(account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/logos/default"
        end
        CakemailApiClient::DeleteLogoResponse.from_json(json_object: response.body)
      end
    end
  end
end
