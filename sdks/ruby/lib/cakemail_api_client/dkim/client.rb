# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/dkim_keys_response"
require_relative "../types/create_dkim_response"
require_relative "../types/dkim_key_response"
require_relative "../types/delete_dkim_key_response"
require "async"

module CakemailApiClient
  class DkimClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::DkimClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all DKIM keys configured for the account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DkimKeysResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_dkim_keys
    def list_dkim_keys(account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/dkim"
      end
      CakemailApiClient::DkimKeysResponse.from_json(json_object: response.body)
    end

    # Create a new DKIM key for a domain. Returns the DNS records
    #  that must be added to your domain's DNS configuration.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param selector [String]
    # @param domain [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateDkimResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_dkim_key(domain: "domain")
    def create_dkim_key(domain:, account_id: nil, selector: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), selector: selector, domain: domain }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/dkim"
      end
      CakemailApiClient::CreateDkimResponse.from_json(json_object: response.body)
    end

    # Retrieve a DKIM key's details, including the DNS records
    #  that need to be configured.
    #
    # @param id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DkimKeyResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_dkim_key(id: 1)
    def get_dkim_key(id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/dkim/#{id}"
      end
      CakemailApiClient::DkimKeyResponse.from_json(json_object: response.body)
    end

    # Delete a DKIM key.
    #
    # @param id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteDkimKeyResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_dkim_key(id: 1)
    def delete_dkim_key(id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/dkim/#{id}"
      end
      CakemailApiClient::DeleteDkimKeyResponse.from_json(json_object: response.body)
    end
  end

  class AsyncDkimClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncDkimClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all DKIM keys configured for the account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DkimKeysResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_dkim_keys
    def list_dkim_keys(account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/dkim"
        end
        CakemailApiClient::DkimKeysResponse.from_json(json_object: response.body)
      end
    end

    # Create a new DKIM key for a domain. Returns the DNS records
    #  that must be added to your domain's DNS configuration.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param selector [String]
    # @param domain [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateDkimResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_dkim_key(domain: "domain")
    def create_dkim_key(domain:, account_id: nil, selector: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            selector: selector,
            domain: domain
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/dkim"
        end
        CakemailApiClient::CreateDkimResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve a DKIM key's details, including the DNS records
    #  that need to be configured.
    #
    # @param id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DkimKeyResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_dkim_key(id: 1)
    def get_dkim_key(id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/dkim/#{id}"
        end
        CakemailApiClient::DkimKeyResponse.from_json(json_object: response.body)
      end
    end

    # Delete a DKIM key.
    #
    # @param id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteDkimKeyResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_dkim_key(id: 1)
    def delete_dkim_key(id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/dkim/#{id}"
        end
        CakemailApiClient::DeleteDkimKeyResponse.from_json(json_object: response.body)
      end
    end
  end
end
