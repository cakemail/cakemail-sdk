# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/campaign_blueprints_response"
require_relative "../types/campaign_blueprint_response"
require "async"

module CakemailApiClient
  class CampaignBlueprintClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::CampaignBlueprintClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all available campaign blueprints. Blueprints are pre-built
    #  campaign designs that can be used as starting points.
    #
    # @param account_id [Integer]
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `tag`
    #  - `not_tag`
    #  - `name`
    #  - `is_owner`
    #  - `is_not_owner`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `created_on`
    #  - `updated_on`
    #  - `name`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignBlueprintsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_campaign_blueprints
    def list_campaign_blueprints(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, sort: nil,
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
          "filter": filter,
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaign-blueprints"
      end
      CakemailApiClient::CampaignBlueprintsResponse.from_json(json_object: response.body)
    end

    # Retrieve the full details of a campaign blueprint, including its
    #  content and metadata.
    #
    # @param blueprint_id [Integer]
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignBlueprintResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_blueprint(blueprint_id: 1)
    def get_campaign_blueprint(blueprint_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaign-blueprints/#{blueprint_id}"
      end
      CakemailApiClient::CampaignBlueprintResponse.from_json(json_object: response.body)
    end

    # Render a campaign blueprint's HTML content for preview.
    #
    # @param blueprint_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_campaign_blueprint(blueprint_id: 1)
    def render_campaign_blueprint(blueprint_id:, request_options: nil)
      @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaign-blueprints/#{blueprint_id}/render"
      end
    end
  end

  class AsyncCampaignBlueprintClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncCampaignBlueprintClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all available campaign blueprints. Blueprints are pre-built
    #  campaign designs that can be used as starting points.
    #
    # @param account_id [Integer]
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `tag`
    #  - `not_tag`
    #  - `name`
    #  - `is_owner`
    #  - `is_not_owner`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `created_on`
    #  - `updated_on`
    #  - `name`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignBlueprintsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_campaign_blueprints
    def list_campaign_blueprints(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, sort: nil,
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
            "filter": filter,
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaign-blueprints"
        end
        CakemailApiClient::CampaignBlueprintsResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the full details of a campaign blueprint, including its
    #  content and metadata.
    #
    # @param blueprint_id [Integer]
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignBlueprintResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_blueprint(blueprint_id: 1)
    def get_campaign_blueprint(blueprint_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaign-blueprints/#{blueprint_id}"
        end
        CakemailApiClient::CampaignBlueprintResponse.from_json(json_object: response.body)
      end
    end

    # Render a campaign blueprint's HTML content for preview.
    #
    # @param blueprint_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_campaign_blueprint(blueprint_id: 1)
    def render_campaign_blueprint(blueprint_id:, request_options: nil)
      Async do
        @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaign-blueprints/#{blueprint_id}/render"
        end
      end
    end
  end
end
