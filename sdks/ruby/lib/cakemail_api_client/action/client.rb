# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/actions_response"
require_relative "../types/action_condition"
require_relative "../types/action_type"
require_relative "../types/action_email_settings"
require_relative "../types/create_action_response"
require_relative "../types/get_action_response"
require_relative "../types/delete_action_response"
require_relative "../types/patch_action_email_settings"
require_relative "../types/patch_action_response"
require_relative "../types/test_email_type"
require_relative "../types/send_test_action_response"
require_relative "../types/links_response"
require "async"

module CakemailApiClient
  class ActionClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::ActionClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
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
    #  api.list_actions(workflow_id: "workflow_id")
    def list_actions(workflow_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil,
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
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions"
      end
      CakemailApiClient::ActionsResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param name [String]
    # @param parent_id [String]
    # @param condition [CakemailApiClient::ActionCondition]
    # @param delay [Integer]
    # @param type [CakemailApiClient::ACTION_TYPE]
    # @param email_settings [Hash] Request of type CakemailApiClient::ActionEmailSettings, as a Hash
    #   * :tracking (Hash)
    #     * :opens (Boolean)
    #     * :clicks_html (Boolean)
    #     * :clicks_text (Boolean)
    #   * :content (Hash)
    #     * :subject (String)
    #     * :html (String)
    #     * :text (String)
    #     * :json (Hash{String => Object})
    #     * :type (CakemailApiClient::ContentType)
    #     * :encoding (CakemailApiClient::Encoding)
    #     * :template (Hash)
    #       * :id (Integer)
    #       * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :sender (Hash)
    #     * :id (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_action(
    #    workflow_id: "workflow_id",
    #    name: "name",
    #    condition: OPENED,
    #    delay: 1,
    #    type: "email"
    #  )
    def create_action(workflow_id:, name:, condition:, delay:, type:, account_id: nil, lock_key: nil, parent_id: nil,
                      email_settings: nil, request_options: nil)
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
          parent_id: parent_id,
          condition: condition,
          delay: delay,
          type: type,
          email_settings: email_settings
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions"
      end
      CakemailApiClient::CreateActionResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_action(workflow_id: "workflow_id", action_id: "action_id")
    def get_action(workflow_id:, action_id:, account_id: nil, lock_key: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "lock_key": lock_key
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions/#{action_id}"
      end
      CakemailApiClient::GetActionResponse.from_json(json_object: response.body)
    end

    # @param action_id [String]
    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_action(action_id: "action_id", workflow_id: "workflow_id")
    def delete_action(action_id:, workflow_id:, account_id: nil, lock_key: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "lock_key": lock_key
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{action_id}/actions/#{workflow_id}"
      end
      CakemailApiClient::DeleteActionResponse.from_json(json_object: response.body)
    end

    # @param action_id [String]
    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param name [String]
    # @param parent_id [String]
    # @param condition [CakemailApiClient::ActionCondition]
    # @param delay [Integer]
    # @param type [CakemailApiClient::ACTION_TYPE]
    # @param email_settings [Hash] Request of type CakemailApiClient::PatchActionEmailSettings, as a Hash
    #   * :tracking (Hash)
    #     * :opens (Boolean)
    #     * :clicks_html (Boolean)
    #     * :clicks_text (Boolean)
    #   * :content (Hash)
    #     * :subject (String)
    #     * :html (String)
    #     * :text (String)
    #     * :json (Hash{String => Object})
    #     * :type (CakemailApiClient::ContentType)
    #     * :encoding (CakemailApiClient::Encoding)
    #   * :sender (Hash)
    #     * :id (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_action(action_id: "action_id", workflow_id: "workflow_id")
    def patch_action(action_id:, workflow_id:, account_id: nil, lock_key: nil, name: nil, parent_id: nil,
                     condition: nil, delay: nil, type: nil, email_settings: nil, request_options: nil)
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
          parent_id: parent_id,
          condition: condition,
          delay: delay,
          type: type,
          email_settings: email_settings
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{action_id}/actions/#{workflow_id}"
      end
      CakemailApiClient::PatchActionResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param contact_id [Integer]
    # @param account_id [Integer]
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_action(workflow_id: "workflow_id", action_id: "action_id")
    def render_action(workflow_id:, action_id:, contact_id: nil, account_id: nil, lock_key: nil, request_options: nil)
      @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "contact_id": contact_id,
          "account_id": account_id,
          "lock_key": lock_key
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions/#{action_id}/render"
      end
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param email [String]
    # @param type [CakemailApiClient::TestEmailType]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendTestActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_test_action(
    #    workflow_id: "workflow_id",
    #    action_id: "action_id",
    #    email: "email"
    #  )
    def send_test_action(workflow_id:, action_id:, email:, account_id: nil, lock_key: nil, type: nil,
                         request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "lock_key": lock_key
        }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), email: email, type: type }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions/#{action_id}/send-test"
      end
      CakemailApiClient::SendTestActionResponse.from_json(json_object: response.body)
    end

    # @param action_id [String]
    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::LinksResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_action_links(action_id: "action_id", workflow_id: "workflow_id")
    def list_action_links(action_id:, workflow_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
        req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{action_id}/actions/#{workflow_id}/links"
      end
      CakemailApiClient::LinksResponse.from_json(json_object: response.body)
    end
  end

  class AsyncActionClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncActionClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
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
    #  api.list_actions(workflow_id: "workflow_id")
    def list_actions(workflow_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil,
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
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions"
        end
        CakemailApiClient::ActionsResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param name [String]
    # @param parent_id [String]
    # @param condition [CakemailApiClient::ActionCondition]
    # @param delay [Integer]
    # @param type [CakemailApiClient::ACTION_TYPE]
    # @param email_settings [Hash] Request of type CakemailApiClient::ActionEmailSettings, as a Hash
    #   * :tracking (Hash)
    #     * :opens (Boolean)
    #     * :clicks_html (Boolean)
    #     * :clicks_text (Boolean)
    #   * :content (Hash)
    #     * :subject (String)
    #     * :html (String)
    #     * :text (String)
    #     * :json (Hash{String => Object})
    #     * :type (CakemailApiClient::ContentType)
    #     * :encoding (CakemailApiClient::Encoding)
    #     * :template (Hash)
    #       * :id (Integer)
    #       * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :sender (Hash)
    #     * :id (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_action(
    #    workflow_id: "workflow_id",
    #    name: "name",
    #    condition: OPENED,
    #    delay: 1,
    #    type: "email"
    #  )
    def create_action(workflow_id:, name:, condition:, delay:, type:, account_id: nil, lock_key: nil, parent_id: nil,
                      email_settings: nil, request_options: nil)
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
            parent_id: parent_id,
            condition: condition,
            delay: delay,
            type: type,
            email_settings: email_settings
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions"
        end
        CakemailApiClient::CreateActionResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_action(workflow_id: "workflow_id", action_id: "action_id")
    def get_action(workflow_id:, action_id:, account_id: nil, lock_key: nil, request_options: nil)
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
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions/#{action_id}"
        end
        CakemailApiClient::GetActionResponse.from_json(json_object: response.body)
      end
    end

    # @param action_id [String]
    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_action(action_id: "action_id", workflow_id: "workflow_id")
    def delete_action(action_id:, workflow_id:, account_id: nil, lock_key: nil, request_options: nil)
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
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{action_id}/actions/#{workflow_id}"
        end
        CakemailApiClient::DeleteActionResponse.from_json(json_object: response.body)
      end
    end

    # @param action_id [String]
    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param name [String]
    # @param parent_id [String]
    # @param condition [CakemailApiClient::ActionCondition]
    # @param delay [Integer]
    # @param type [CakemailApiClient::ACTION_TYPE]
    # @param email_settings [Hash] Request of type CakemailApiClient::PatchActionEmailSettings, as a Hash
    #   * :tracking (Hash)
    #     * :opens (Boolean)
    #     * :clicks_html (Boolean)
    #     * :clicks_text (Boolean)
    #   * :content (Hash)
    #     * :subject (String)
    #     * :html (String)
    #     * :text (String)
    #     * :json (Hash{String => Object})
    #     * :type (CakemailApiClient::ContentType)
    #     * :encoding (CakemailApiClient::Encoding)
    #   * :sender (Hash)
    #     * :id (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_action(action_id: "action_id", workflow_id: "workflow_id")
    def patch_action(action_id:, workflow_id:, account_id: nil, lock_key: nil, name: nil, parent_id: nil,
                     condition: nil, delay: nil, type: nil, email_settings: nil, request_options: nil)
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
            parent_id: parent_id,
            condition: condition,
            delay: delay,
            type: type,
            email_settings: email_settings
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{action_id}/actions/#{workflow_id}"
        end
        CakemailApiClient::PatchActionResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param contact_id [Integer]
    # @param account_id [Integer]
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_action(workflow_id: "workflow_id", action_id: "action_id")
    def render_action(workflow_id:, action_id:, contact_id: nil, account_id: nil, lock_key: nil, request_options: nil)
      Async do
        @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "contact_id": contact_id,
            "account_id": account_id,
            "lock_key": lock_key
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions/#{action_id}/render"
        end
      end
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param lock_key [String] Locking key, preventing other users from modifying this workflow for a short
    #  period.
    # @param email [String]
    # @param type [CakemailApiClient::TestEmailType]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendTestActionResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_test_action(
    #    workflow_id: "workflow_id",
    #    action_id: "action_id",
    #    email: "email"
    #  )
    def send_test_action(workflow_id:, action_id:, email:, account_id: nil, lock_key: nil, type: nil,
                         request_options: nil)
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
          req.body = { **(request_options&.additional_body_parameters || {}), email: email, type: type }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{workflow_id}/actions/#{action_id}/send-test"
        end
        CakemailApiClient::SendTestActionResponse.from_json(json_object: response.body)
      end
    end

    # @param action_id [String]
    # @param workflow_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::LinksResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_action_links(action_id: "action_id", workflow_id: "workflow_id")
    def list_action_links(action_id:, workflow_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
          req.url "#{@request_client.get_url(request_options: request_options)}/workflows/#{action_id}/actions/#{workflow_id}/links"
        end
        CakemailApiClient::LinksResponse.from_json(json_object: response.body)
      end
    end
  end
end
