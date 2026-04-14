# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/workflow_blueprints_response"
require_relative "../types/workflow_blueprint_response"
require_relative "../types/actions_response"
require_relative "../types/workflow_blueprint_action_response"
require "async"

module CakemailApiClient
  class WorkflowBlueprintClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::WorkflowBlueprintClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `description`
    #  - `goal`
    #  - `created_on`
    #  - `updated_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::WorkflowBlueprintsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_workflow_blueprints
    def list_workflow_blueprints(page: nil, per_page: nil, with_count: nil, sort: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflow-blueprints"
      end
      CakemailApiClient::WorkflowBlueprintsResponse.from_json(json_object: response.body)
    end

    # @param blueprint_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::WorkflowBlueprintResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_workflow_blueprint(blueprint_id: "blueprint_id")
    def get_workflow_blueprint(blueprint_id:, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflow-blueprints/#{blueprint_id}"
      end
      CakemailApiClient::WorkflowBlueprintResponse.from_json(json_object: response.body)
    end

    # @param blueprint_id [String]
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `created_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActionsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_workflow_blueprint_actions(blueprint_id: "blueprint_id")
    def list_workflow_blueprint_actions(blueprint_id:, page: nil, per_page: nil, with_count: nil, sort: nil,
                                        request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflow-blueprints/#{blueprint_id}/actions"
      end
      CakemailApiClient::ActionsResponse.from_json(json_object: response.body)
    end

    # @param blueprint_id [String]
    # @param action_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::WorkflowBlueprintActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_workflow_blueprint_action(blueprint_id: "blueprint_id", action_id: "action_id")
    def get_workflow_blueprint_action(blueprint_id:, action_id:, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflow-blueprints/#{blueprint_id}/actions/#{action_id}"
      end
      CakemailApiClient::WorkflowBlueprintActionResponse.from_json(json_object: response.body)
    end
  end

  class AsyncWorkflowBlueprintClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncWorkflowBlueprintClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `description`
    #  - `goal`
    #  - `created_on`
    #  - `updated_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::WorkflowBlueprintsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_workflow_blueprints
    def list_workflow_blueprints(page: nil, per_page: nil, with_count: nil, sort: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflow-blueprints"
        end
        CakemailApiClient::WorkflowBlueprintsResponse.from_json(json_object: response.body)
      end
    end

    # @param blueprint_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::WorkflowBlueprintResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_workflow_blueprint(blueprint_id: "blueprint_id")
    def get_workflow_blueprint(blueprint_id:, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflow-blueprints/#{blueprint_id}"
        end
        CakemailApiClient::WorkflowBlueprintResponse.from_json(json_object: response.body)
      end
    end

    # @param blueprint_id [String]
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `created_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActionsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_workflow_blueprint_actions(blueprint_id: "blueprint_id")
    def list_workflow_blueprint_actions(blueprint_id:, page: nil, per_page: nil, with_count: nil, sort: nil,
                                        request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflow-blueprints/#{blueprint_id}/actions"
        end
        CakemailApiClient::ActionsResponse.from_json(json_object: response.body)
      end
    end

    # @param blueprint_id [String]
    # @param action_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::WorkflowBlueprintActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_workflow_blueprint_action(blueprint_id: "blueprint_id", action_id: "action_id")
    def get_workflow_blueprint_action(blueprint_id:, action_id:, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflow-blueprints/#{blueprint_id}/actions/#{action_id}"
        end
        CakemailApiClient::WorkflowBlueprintActionResponse.from_json(json_object: response.body)
      end
    end
  end
end
