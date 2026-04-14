# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/tag_response"
require_relative "../types/delete_tag_response"
require_relative "../types/patch_tag_response"
require_relative "../types/tags_response"
require_relative "../types/create_tag_response"
require "async"

module CakemailApiClient
  class TagsClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::TagsClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Retrieve the details of a contact tag.
    #
    # @param tag [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TagResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_tag(tag: "tag")
    def show_tag(tag:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/tags/#{tag}"
      end
      CakemailApiClient::TagResponse.from_json(json_object: response.body)
    end

    # Delete a contact tag. The tag is removed from all contacts that had it.
    #
    # @param tag [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteTagResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_tag(tag: "tag")
    def delete_tag(tag:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/tags/#{tag}"
      end
      CakemailApiClient::DeleteTagResponse.from_json(json_object: response.body)
    end

    # Update a contact tag's name.
    #
    # @param tag [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param patch_tag_tag [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchTagResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_tag(tag: "tag", patch_tag_tag: "tag")
    def patch_tag(tag:, patch_tag_tag:, account_id: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), tag: patch_tag_tag }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/tags/#{tag}"
      end
      CakemailApiClient::PatchTagResponse.from_json(json_object: response.body)
    end

    # List all contact tags in the account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TagsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_tags
    def list_tags(account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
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
        req.url "#{@request_client.get_url(request_options: request_options)}/tags"
      end
      CakemailApiClient::TagsResponse.from_json(json_object: response.body)
    end

    # Create a new contact tag.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param tag [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateTagResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_tag(tag: "tag")
    def create_tag(tag:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), tag: tag }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/tags"
      end
      CakemailApiClient::CreateTagResponse.from_json(json_object: response.body)
    end
  end

  class AsyncTagsClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncTagsClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Retrieve the details of a contact tag.
    #
    # @param tag [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TagResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.show_tag(tag: "tag")
    def show_tag(tag:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/tags/#{tag}"
        end
        CakemailApiClient::TagResponse.from_json(json_object: response.body)
      end
    end

    # Delete a contact tag. The tag is removed from all contacts that had it.
    #
    # @param tag [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteTagResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_tag(tag: "tag")
    def delete_tag(tag:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/tags/#{tag}"
        end
        CakemailApiClient::DeleteTagResponse.from_json(json_object: response.body)
      end
    end

    # Update a contact tag's name.
    #
    # @param tag [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param patch_tag_tag [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchTagResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_tag(tag: "tag", patch_tag_tag: "tag")
    def patch_tag(tag:, patch_tag_tag:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), tag: patch_tag_tag }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/tags/#{tag}"
        end
        CakemailApiClient::PatchTagResponse.from_json(json_object: response.body)
      end
    end

    # List all contact tags in the account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TagsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_tags
    def list_tags(account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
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
          req.url "#{@request_client.get_url(request_options: request_options)}/tags"
        end
        CakemailApiClient::TagsResponse.from_json(json_object: response.body)
      end
    end

    # Create a new contact tag.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param tag [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateTagResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_tag(tag: "tag")
    def create_tag(tag:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), tag: tag }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/tags"
        end
        CakemailApiClient::CreateTagResponse.from_json(json_object: response.body)
      end
    end
  end
end
