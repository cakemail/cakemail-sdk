# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/domains_response"
require_relative "../types/domains"
require_relative "../types/patch_domains_response"
require_relative "../types/validate_domains_response"
require "async"

module CakemailApiClient
  class DomainClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::DomainClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Show the Tracking and Bounce domains.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DomainsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_domains
    def show_domains(account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/domains/default"
      end
      CakemailApiClient::DomainsResponse.from_json(json_object: response.body)
    end

    # Change the Tracking and Bounce domains.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param domains [Hash] Custom domain configurationRequest of type CakemailApiClient::Domains, as a Hash
    #   * :bounce (String)
    #   * :tracking (String)
    #   * :forward (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchDomainsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_domains(domains: {  })
    def patch_domains(domains:, account_id: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), domains: domains }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/domains/default"
      end
      CakemailApiClient::PatchDomainsResponse.from_json(json_object: response.body)
    end

    # Validate and return the DNS entries for the Tracking and the Bounce domains.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ValidateDomainsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.validate_domains
    def validate_domains(account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/domains/default/validate"
      end
      CakemailApiClient::ValidateDomainsResponse.from_json(json_object: response.body)
    end
  end

  class AsyncDomainClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncDomainClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Show the Tracking and Bounce domains.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DomainsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_domains
    def show_domains(account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/domains/default"
        end
        CakemailApiClient::DomainsResponse.from_json(json_object: response.body)
      end
    end

    # Change the Tracking and Bounce domains.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param domains [Hash] Custom domain configurationRequest of type CakemailApiClient::Domains, as a Hash
    #   * :bounce (String)
    #   * :tracking (String)
    #   * :forward (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchDomainsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_domains(domains: {  })
    def patch_domains(domains:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), domains: domains }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/domains/default"
        end
        CakemailApiClient::PatchDomainsResponse.from_json(json_object: response.body)
      end
    end

    # Validate and return the DNS entries for the Tracking and the Bounce domains.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ValidateDomainsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.validate_domains
    def validate_domains(account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/domains/default/validate"
        end
        CakemailApiClient::ValidateDomainsResponse.from_json(json_object: response.body)
      end
    end
  end
end
