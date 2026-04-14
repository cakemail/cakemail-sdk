# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/custom_attributes_response"
require_relative "../types/custom_attribute_type"
require_relative "../types/create_attribute_response"
require_relative "../types/custom_attribute_response"
require_relative "../types/delete_custom_attribute_response"
require "async"

module CakemailApiClient
  class CustomAttributeClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::CustomAttributeClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all custom attributes defined for the account.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CustomAttributesResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_custom_attributes(list_id: 1)
    def list_custom_attributes(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/custom-attributes"
      end
      CakemailApiClient::CustomAttributesResponse.from_json(json_object: response.body)
    end

    # Define a new custom attribute for contacts.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Cannot be one of the reserved terms: id, email, status, registered, bounce_type,
    #  bounce_count, tags, _tags
    # @param type [CakemailApiClient::CustomAttributeType]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateAttributeResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_custom_attribute(
    #    list_id: 1,
    #    name: "name",
    #    type: TEXT
    #  )
    def create_custom_attribute(list_id:, name:, type:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), name: name, type: type }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/custom-attributes"
      end
      CakemailApiClient::CreateAttributeResponse.from_json(json_object: response.body)
    end

    # Retrieve the details of a custom attribute.
    #
    # @param list_id [Integer]
    # @param name [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CustomAttributeResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_custom_attribute(list_id: 1, name: "name")
    def get_custom_attribute(list_id:, name:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/custom-attributes/#{name}"
      end
      CakemailApiClient::CustomAttributeResponse.from_json(json_object: response.body)
    end

    # Delete a custom attribute definition. Existing values on contacts are removed.
    #
    # @param list_id [Integer]
    # @param name [String] Cannot be one of the reserved terms: id, email, status, registered, bounce_type,
    #  bounce_count, tags, _tags
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteCustomAttributeResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_custom_attribute(list_id: 1, name: "name")
    def delete_custom_attribute(list_id:, name:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/custom-attributes/#{name}"
      end
      CakemailApiClient::DeleteCustomAttributeResponse.from_json(json_object: response.body)
    end
  end

  class AsyncCustomAttributeClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncCustomAttributeClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all custom attributes defined for the account.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CustomAttributesResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_custom_attributes(list_id: 1)
    def list_custom_attributes(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/custom-attributes"
        end
        CakemailApiClient::CustomAttributesResponse.from_json(json_object: response.body)
      end
    end

    # Define a new custom attribute for contacts.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Cannot be one of the reserved terms: id, email, status, registered, bounce_type,
    #  bounce_count, tags, _tags
    # @param type [CakemailApiClient::CustomAttributeType]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateAttributeResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_custom_attribute(
    #    list_id: 1,
    #    name: "name",
    #    type: TEXT
    #  )
    def create_custom_attribute(list_id:, name:, type:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), name: name, type: type }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/custom-attributes"
        end
        CakemailApiClient::CreateAttributeResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the details of a custom attribute.
    #
    # @param list_id [Integer]
    # @param name [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CustomAttributeResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_custom_attribute(list_id: 1, name: "name")
    def get_custom_attribute(list_id:, name:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/custom-attributes/#{name}"
        end
        CakemailApiClient::CustomAttributeResponse.from_json(json_object: response.body)
      end
    end

    # Delete a custom attribute definition. Existing values on contacts are removed.
    #
    # @param list_id [Integer]
    # @param name [String] Cannot be one of the reserved terms: id, email, status, registered, bounce_type,
    #  bounce_count, tags, _tags
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteCustomAttributeResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_custom_attribute(list_id: 1, name: "name")
    def delete_custom_attribute(list_id:, name:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/custom-attributes/#{name}"
        end
        CakemailApiClient::DeleteCustomAttributeResponse.from_json(json_object: response.body)
      end
    end
  end
end
