# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/segments_response"
require_relative "../types/create_segment_response"
require_relative "../types/segment_response"
require_relative "../types/delete_segment_response"
require_relative "../types/patch_segment_response"
require "async"

module CakemailApiClient
  class SegmentClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::SegmentClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all segments defined for a list. Each segment includes its query
    #  definition, the number of campaigns using it, and when it was last used.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `name`
    #  - `created_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SegmentsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_segments(list_id: 1)
    def list_segments(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil,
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
          "with_count": with_count,
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments"
      end
      CakemailApiClient::SegmentsResponse.from_json(json_object: response.body)
    end

    # Create a new segment for a list. The segment query can be defined
    #  using one of three formats: SQL-like expression, FIQL, or JSON.
    #  Exactly one format must be provided.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param query [String] SQL-like expression (use one of query, fiql and json)
    # @param fiql [String] FIQL expression (use one of query, fiql and json)
    # @param json [Hash{String => Object}] JSON expression (use one of query, fiql and json)
    # @param name [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSegmentResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_segment(list_id: 1, name: "name")
    def create_segment(list_id:, name:, account_id: nil, query: nil, fiql: nil, json: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          query: query,
          fiql: fiql,
          json: json,
          name: name
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments"
      end
      CakemailApiClient::CreateSegmentResponse.from_json(json_object: response.body)
    end

    # Retrieve the full details of a segment, including its query definition
    #  in all available formats (SQL-like, FIQL, and JSON).
    #
    # @param list_id [Integer]
    # @param segment_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SegmentResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_segment(list_id: 1, segment_id: 1)
    def get_segment(list_id:, segment_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments/#{segment_id}"
      end
      CakemailApiClient::SegmentResponse.from_json(json_object: response.body)
    end

    # Delete a segment. Campaigns that were using this segment will no longer
    #  have a segment filter applied.
    #
    # @param list_id [Integer]
    # @param segment_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSegmentResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_segment(list_id: 1, segment_id: 1)
    def delete_segment(list_id:, segment_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments/#{segment_id}"
      end
      CakemailApiClient::DeleteSegmentResponse.from_json(json_object: response.body)
    end

    # Update a segment's name or query. All fields are optional — only
    #  provided fields are updated. At most one query format can be provided.
    #
    # @param list_id [Integer]
    # @param segment_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param query [String] SQL-like expression (use one of query, fiql and json)
    # @param fiql [String] FIQL expression (use one of query, fiql and json)
    # @param json [Hash{String => Object}] JSON expression (use one of query, fiql and json)
    # @param name [String] Segment Name
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchSegmentResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_segment(list_id: 1, segment_id: 1)
    def patch_segment(list_id:, segment_id:, account_id: nil, query: nil, fiql: nil, json: nil, name: nil,
                      request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          query: query,
          fiql: fiql,
          json: json,
          name: name
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments/#{segment_id}"
      end
      CakemailApiClient::PatchSegmentResponse.from_json(json_object: response.body)
    end
  end

  class AsyncSegmentClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncSegmentClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all segments defined for a list. Each segment includes its query
    #  definition, the number of campaigns using it, and when it was last used.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `name`
    #  - `created_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SegmentsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_segments(list_id: 1)
    def list_segments(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil,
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
            "with_count": with_count,
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments"
        end
        CakemailApiClient::SegmentsResponse.from_json(json_object: response.body)
      end
    end

    # Create a new segment for a list. The segment query can be defined
    #  using one of three formats: SQL-like expression, FIQL, or JSON.
    #  Exactly one format must be provided.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param query [String] SQL-like expression (use one of query, fiql and json)
    # @param fiql [String] FIQL expression (use one of query, fiql and json)
    # @param json [Hash{String => Object}] JSON expression (use one of query, fiql and json)
    # @param name [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSegmentResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_segment(list_id: 1, name: "name")
    def create_segment(list_id:, name:, account_id: nil, query: nil, fiql: nil, json: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            query: query,
            fiql: fiql,
            json: json,
            name: name
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments"
        end
        CakemailApiClient::CreateSegmentResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the full details of a segment, including its query definition
    #  in all available formats (SQL-like, FIQL, and JSON).
    #
    # @param list_id [Integer]
    # @param segment_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SegmentResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_segment(list_id: 1, segment_id: 1)
    def get_segment(list_id:, segment_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments/#{segment_id}"
        end
        CakemailApiClient::SegmentResponse.from_json(json_object: response.body)
      end
    end

    # Delete a segment. Campaigns that were using this segment will no longer
    #  have a segment filter applied.
    #
    # @param list_id [Integer]
    # @param segment_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSegmentResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_segment(list_id: 1, segment_id: 1)
    def delete_segment(list_id:, segment_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments/#{segment_id}"
        end
        CakemailApiClient::DeleteSegmentResponse.from_json(json_object: response.body)
      end
    end

    # Update a segment's name or query. All fields are optional — only
    #  provided fields are updated. At most one query format can be provided.
    #
    # @param list_id [Integer]
    # @param segment_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param query [String] SQL-like expression (use one of query, fiql and json)
    # @param fiql [String] FIQL expression (use one of query, fiql and json)
    # @param json [Hash{String => Object}] JSON expression (use one of query, fiql and json)
    # @param name [String] Segment Name
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchSegmentResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_segment(list_id: 1, segment_id: 1)
    def patch_segment(list_id:, segment_id:, account_id: nil, query: nil, fiql: nil, json: nil, name: nil,
                      request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            query: query,
            fiql: fiql,
            json: json,
            name: name
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/segments/#{segment_id}"
        end
        CakemailApiClient::PatchSegmentResponse.from_json(json_object: response.body)
      end
    end
  end
end
