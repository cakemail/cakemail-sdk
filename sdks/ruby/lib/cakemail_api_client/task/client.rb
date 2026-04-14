# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/list_tasks_response"
require_relative "../types/task_response"
require "async"

module CakemailApiClient
  class TaskClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::TaskClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Show all asynchronous Task.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `status`
    #  - `created_on`
    #  - `expires_on`
    # @param filter [String] Valid Terms:
    #  - `type`
    #  - `status`
    #  - `list_id`
    #  - `progress`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListTasksResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_tasks
    def list_tasks(account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil, filter: nil,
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
          "sort": sort,
          "filter": filter
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/tasks"
      end
      CakemailApiClient::ListTasksResponse.from_json(json_object: response.body)
    end

    # Show an asynchronous Task.
    #
    # @param task_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TaskResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_task(task_id: "task_id")
    def get_task(task_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/tasks/#{task_id}"
      end
      CakemailApiClient::TaskResponse.from_json(json_object: response.body)
    end

    # Delete an asynchronous Task.
    #
    # @param task_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TaskResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_task(task_id: "task_id")
    def delete_task(task_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/tasks/#{task_id}"
      end
      CakemailApiClient::TaskResponse.from_json(json_object: response.body)
    end
  end

  class AsyncTaskClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncTaskClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Show all asynchronous Task.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `status`
    #  - `created_on`
    #  - `expires_on`
    # @param filter [String] Valid Terms:
    #  - `type`
    #  - `status`
    #  - `list_id`
    #  - `progress`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListTasksResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_tasks
    def list_tasks(account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil, filter: nil,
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
            "sort": sort,
            "filter": filter
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/tasks"
        end
        CakemailApiClient::ListTasksResponse.from_json(json_object: response.body)
      end
    end

    # Show an asynchronous Task.
    #
    # @param task_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TaskResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_task(task_id: "task_id")
    def get_task(task_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/tasks/#{task_id}"
        end
        CakemailApiClient::TaskResponse.from_json(json_object: response.body)
      end
    end

    # Delete an asynchronous Task.
    #
    # @param task_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TaskResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_task(task_id: "task_id")
    def delete_task(task_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/tasks/#{task_id}"
        end
        CakemailApiClient::TaskResponse.from_json(json_object: response.body)
      end
    end
  end
end
