# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/list_workflows_response"
require_relative "../types/workflow_trigger"
require_relative "../types/workflow_audience"
require_relative "../types/workflow_from_blueprint"
require_relative "../types/create_workflow_response"
require_relative "../types/get_workflow_response"
require_relative "../types/delete_workflow_response"
require_relative "../types/patch_workflow_response"
require_relative "../types/activate_workflow_response"
require_relative "../types/deactivate_workflow_response"
require_relative "../types/lock_workflow_response"
require_relative "../types/unlock_workflow_response"
require "async"

module CakemailApiClient
  class WorkflowClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::WorkflowClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `description`
    #  - `goal`
    #  - `status`
    #  - `created_on`
    #  - `updated_on`
    #  - `activated_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListWorkflowsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_workflows
    def list_workflows(account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil, request_options: nil)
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
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows"
      end
      CakemailApiClient::ListWorkflowsResponse.from_json(json_object: response.body)
    end

    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param name [String]
    # @param goal [String]
    # @param description [String]
    # @param trigger [CakemailApiClient::WorkflowTrigger]
    # @param audience [Hash] Request of type CakemailApiClient::WorkflowAudience, as a Hash
    #   * :list_id (Integer)
    #   * :segment_id (Integer)
    # @param blueprint [Hash] Request of type CakemailApiClient::WorkflowFromBlueprint, as a Hash
    #   * :id (String)
    #   * :email_settings (Hash)
    #     * :sender (Hash)
    #       * :id (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_workflow(audience: { list_id: 1 })
    def create_workflow(audience:, account_id: nil, lock_key: nil, name: nil, goal: nil, description: nil,
                        trigger: nil, blueprint: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "lock_key": lock_key
        }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          goal: goal,
          description: description,
          trigger: trigger,
          audience: audience,
          blueprint: blueprint
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows"
      end
      CakemailApiClient::CreateWorkflowResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_workflow(workflow_id: "workflow_id")
    def get_workflow(workflow_id:, account_id: nil, lock_key: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "lock_key": lock_key
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}"
      end
      CakemailApiClient::GetWorkflowResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_workflow(workflow_id: "workflow_id")
    def delete_workflow(workflow_id:, account_id: nil, lock_key: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "lock_key": lock_key
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}"
      end
      CakemailApiClient::DeleteWorkflowResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param name [String]
    # @param goal [String]
    # @param description [String]
    # @param trigger [CakemailApiClient::WorkflowTrigger]
    # @param audience [Hash] Request of type CakemailApiClient::WorkflowAudience, as a Hash
    #   * :list_id (Integer)
    #   * :segment_id (Integer)
    # @param blueprint [Hash] Request of type CakemailApiClient::WorkflowFromBlueprint, as a Hash
    #   * :id (String)
    #   * :email_settings (Hash)
    #     * :sender (Hash)
    #       * :id (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_workflow(workflow_id: "workflow_id")
    def patch_workflow(workflow_id:, account_id: nil, lock_key: nil, name: nil, goal: nil, description: nil,
                       trigger: nil, audience: nil, blueprint: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "lock_key": lock_key
        }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          goal: goal,
          description: description,
          trigger: trigger,
          audience: audience,
          blueprint: blueprint
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}"
      end
      CakemailApiClient::PatchWorkflowResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param sender_email [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActivateWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.activate_workflow(workflow_id: "workflow_id")
    def activate_workflow(workflow_id:, account_id: nil, lock_key: nil, sender_email: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "lock_key": lock_key,
          "sender_email": sender_email
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/activate"
      end
      CakemailApiClient::ActivateWorkflowResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeactivateWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.deactivate_workflow(workflow_id: "workflow_id")
    def deactivate_workflow(workflow_id:, account_id: nil, lock_key: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "lock_key": lock_key
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/deactivate"
      end
      CakemailApiClient::DeactivateWorkflowResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param key [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::LockWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.lock_workflow(workflow_id: "workflow_id", key: "key")
    def lock_workflow(workflow_id:, key:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), key: key }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/lock"
      end
      CakemailApiClient::LockWorkflowResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param key [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnlockWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unlock_workflow(workflow_id: "workflow_id", key: "key")
    def unlock_workflow(workflow_id:, key:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), key: key }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/unlock"
      end
      CakemailApiClient::UnlockWorkflowResponse.from_json(json_object: response.body)
    end
  end

  class AsyncWorkflowClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncWorkflowClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `description`
    #  - `goal`
    #  - `status`
    #  - `created_on`
    #  - `updated_on`
    #  - `activated_on`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListWorkflowsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_workflows
    def list_workflows(account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil, request_options: nil)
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
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows"
        end
        CakemailApiClient::ListWorkflowsResponse.from_json(json_object: response.body)
      end
    end

    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param name [String]
    # @param goal [String]
    # @param description [String]
    # @param trigger [CakemailApiClient::WorkflowTrigger]
    # @param audience [Hash] Request of type CakemailApiClient::WorkflowAudience, as a Hash
    #   * :list_id (Integer)
    #   * :segment_id (Integer)
    # @param blueprint [Hash] Request of type CakemailApiClient::WorkflowFromBlueprint, as a Hash
    #   * :id (String)
    #   * :email_settings (Hash)
    #     * :sender (Hash)
    #       * :id (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_workflow(audience: { list_id: 1 })
    def create_workflow(audience:, account_id: nil, lock_key: nil, name: nil, goal: nil, description: nil,
                        trigger: nil, blueprint: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "lock_key": lock_key
          }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            goal: goal,
            description: description,
            trigger: trigger,
            audience: audience,
            blueprint: blueprint
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows"
        end
        CakemailApiClient::CreateWorkflowResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_workflow(workflow_id: "workflow_id")
    def get_workflow(workflow_id:, account_id: nil, lock_key: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "lock_key": lock_key
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}"
        end
        CakemailApiClient::GetWorkflowResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_workflow(workflow_id: "workflow_id")
    def delete_workflow(workflow_id:, account_id: nil, lock_key: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "lock_key": lock_key
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}"
        end
        CakemailApiClient::DeleteWorkflowResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param name [String]
    # @param goal [String]
    # @param description [String]
    # @param trigger [CakemailApiClient::WorkflowTrigger]
    # @param audience [Hash] Request of type CakemailApiClient::WorkflowAudience, as a Hash
    #   * :list_id (Integer)
    #   * :segment_id (Integer)
    # @param blueprint [Hash] Request of type CakemailApiClient::WorkflowFromBlueprint, as a Hash
    #   * :id (String)
    #   * :email_settings (Hash)
    #     * :sender (Hash)
    #       * :id (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_workflow(workflow_id: "workflow_id")
    def patch_workflow(workflow_id:, account_id: nil, lock_key: nil, name: nil, goal: nil, description: nil,
                       trigger: nil, audience: nil, blueprint: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "lock_key": lock_key
          }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            goal: goal,
            description: description,
            trigger: trigger,
            audience: audience,
            blueprint: blueprint
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}"
        end
        CakemailApiClient::PatchWorkflowResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param sender_email [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActivateWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.activate_workflow(workflow_id: "workflow_id")
    def activate_workflow(workflow_id:, account_id: nil, lock_key: nil, sender_email: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "lock_key": lock_key,
            "sender_email": sender_email
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/activate"
        end
        CakemailApiClient::ActivateWorkflowResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeactivateWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.deactivate_workflow(workflow_id: "workflow_id")
    def deactivate_workflow(workflow_id:, account_id: nil, lock_key: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "lock_key": lock_key
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/deactivate"
        end
        CakemailApiClient::DeactivateWorkflowResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param key [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::LockWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.lock_workflow(workflow_id: "workflow_id", key: "key")
    def lock_workflow(workflow_id:, key:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), key: key }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/lock"
        end
        CakemailApiClient::LockWorkflowResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param key [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnlockWorkflowResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unlock_workflow(workflow_id: "workflow_id", key: "key")
    def unlock_workflow(workflow_id:, key:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), key: key }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/unlock"
        end
        CakemailApiClient::UnlockWorkflowResponse.from_json(json_object: response.body)
      end
    end
  end
end
