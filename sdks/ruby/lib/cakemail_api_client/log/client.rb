# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/list_logs_response"
require_relative "../types/campaign_logs_response"
require_relative "../types/action_logs_response"
require_relative "../types/campaign_log_exports_response"
require_relative "../types/create_campaign_log_export_response"
require_relative "../types/download_campaign_log_export_response"
require_relative "../types/list_logs_exports_response"
require_relative "../types/create_list_logs_export_response"
require_relative "../types/download_list_logs_export_response"
require "async"

module CakemailApiClient
  class LogClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::LogClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Get activity logs for a list, including subscription and unsubscription events.
    #
    # @param list_id [Integer]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `track_id`
    #  - `log_id`
    #  - `start_id`
    #  - `end_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_list_logs(list_id: 1)
    def get_list_logs(list_id:, start_time: nil, end_time: nil, account_id: nil, page: nil, per_page: nil,
                      with_count: nil, filter: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "start_time": start_time,
          "end_time": end_time,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "filter": filter
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/lists/#{list_id}"
      end
      CakemailApiClient::ListLogsResponse.from_json(json_object: response.body)
    end

    # Get activity logs for a campaign, including sends, opens, clicks, and bounces.
    #
    # @param campaign_id [Integer]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param cursor [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `link_id`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `log_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `time`
    #  - `log_id`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_logs(campaign_id: 1)
    def get_campaign_logs(campaign_id:, start_time: nil, end_time: nil, cursor: nil, account_id: nil, page: nil,
                          per_page: nil, with_count: nil, filter: nil, sort: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "start_time": start_time,
          "end_time": end_time,
          "cursor": cursor,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "filter": filter,
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/campaigns/#{campaign_id}"
      end
      CakemailApiClient::CampaignLogsResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `link_id`
    #  - `contact_id`
    #  - `email`
    #  - `log_id`
    #  - `track_id`
    #  - `type`
    #  - `group_by_contact`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `time`
    #  - `log_id`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActionLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_action_logs(workflow_id: "workflow_id", action_id: "action_id")
    def get_action_logs(workflow_id:, action_id:, start_time: nil, end_time: nil, account_id: nil, page: nil,
                        per_page: nil, with_count: nil, filter: nil, sort: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "start_time": start_time,
          "end_time": end_time,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "filter": filter,
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/workflows/#{workflow_id}/actions/#{action_id}"
      end
      CakemailApiClient::ActionLogsResponse.from_json(json_object: response.body)
    end

    # Show all campaign log exports
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignLogExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_campaign_log_exports(campaign_id: 1)
    def list_campaign_log_exports(campaign_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/campaigns/#{campaign_id}/exports"
      end
      CakemailApiClient::CampaignLogExportsResponse.from_json(json_object: response.body)
    end

    # Export to CSV a campaign log.
    #
    # @param campaign_id [Integer]
    # @param description [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `link_id`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `log_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param create_campaign_log_export_request_description [String]
    # @param create_campaign_log_export_request_filter [String] Valid Terms:
    #  - `additional_info`
    #  - `link_id`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `log_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateCampaignLogExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.campaign_log_export_create(campaign_id: 1)
    def campaign_log_export_create(campaign_id:, description: nil, account_id: nil, filter: nil,
                                   create_campaign_log_export_request_description: nil, create_campaign_log_export_request_filter: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "description": description,
          "account_id": account_id,
          "filter": filter
        }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          description: create_campaign_log_export_request_description,
          filter: create_campaign_log_export_request_filter
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/campaigns/#{campaign_id}/exports"
      end
      CakemailApiClient::CreateCampaignLogExportResponse.from_json(json_object: response.body)
    end

    # Returns the URL to download the exported CSV file.
    #
    # @param campaign_log_export_id [String]
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadCampaignLogExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.campaign_log_export_download(campaign_log_export_id: "campaign_log_export_id", campaign_id: 1)
    def campaign_log_export_download(campaign_log_export_id:, campaign_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/campaigns/#{campaign_log_export_id}/exports/#{campaign_id}/download"
      end
      CakemailApiClient::DownloadCampaignLogExportResponse.from_json(json_object: response.body)
    end

    # Show all list logs exports
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListLogsExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_list_logs_exports(list_id: 1)
    def list_list_logs_exports(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/lists/#{list_id}/exports"
      end
      CakemailApiClient::ListLogsExportsResponse.from_json(json_object: response.body)
    end

    # Export List Activity Logs to CSV.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param description [String]
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `track_id`
    #  - `log_id`
    #  - `start_id`
    #  - `end_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateListLogsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_logs_export_create(list_id: 1)
    def list_logs_export_create(list_id:, account_id: nil, description: nil, filter: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          description: description,
          filter: filter
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/lists/#{list_id}/exports"
      end
      CakemailApiClient::CreateListLogsExportResponse.from_json(json_object: response.body)
    end

    # Returns the URL to download the exported CSV file.
    #
    # @param list_logs_export_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadListLogsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_logs_export_download(list_logs_export_id: "list_logs_export_id", list_id: 1)
    def list_logs_export_download(list_logs_export_id:, list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/logs/lists/#{list_logs_export_id}/exports/#{list_id}/download"
      end
      CakemailApiClient::DownloadListLogsExportResponse.from_json(json_object: response.body)
    end
  end

  class AsyncLogClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncLogClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Get activity logs for a list, including subscription and unsubscription events.
    #
    # @param list_id [Integer]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `track_id`
    #  - `log_id`
    #  - `start_id`
    #  - `end_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_list_logs(list_id: 1)
    def get_list_logs(list_id:, start_time: nil, end_time: nil, account_id: nil, page: nil, per_page: nil,
                      with_count: nil, filter: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "start_time": start_time,
            "end_time": end_time,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "filter": filter
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/lists/#{list_id}"
        end
        CakemailApiClient::ListLogsResponse.from_json(json_object: response.body)
      end
    end

    # Get activity logs for a campaign, including sends, opens, clicks, and bounces.
    #
    # @param campaign_id [Integer]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param cursor [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `link_id`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `log_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `time`
    #  - `log_id`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_logs(campaign_id: 1)
    def get_campaign_logs(campaign_id:, start_time: nil, end_time: nil, cursor: nil, account_id: nil, page: nil,
                          per_page: nil, with_count: nil, filter: nil, sort: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "start_time": start_time,
            "end_time": end_time,
            "cursor": cursor,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "filter": filter,
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/campaigns/#{campaign_id}"
        end
        CakemailApiClient::CampaignLogsResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `link_id`
    #  - `contact_id`
    #  - `email`
    #  - `log_id`
    #  - `track_id`
    #  - `type`
    #  - `group_by_contact`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `time`
    #  - `log_id`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActionLogsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_action_logs(workflow_id: "workflow_id", action_id: "action_id")
    def get_action_logs(workflow_id:, action_id:, start_time: nil, end_time: nil, account_id: nil, page: nil,
                        per_page: nil, with_count: nil, filter: nil, sort: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "start_time": start_time,
            "end_time": end_time,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "filter": filter,
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/workflows/#{workflow_id}/actions/#{action_id}"
        end
        CakemailApiClient::ActionLogsResponse.from_json(json_object: response.body)
      end
    end

    # Show all campaign log exports
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignLogExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_campaign_log_exports(campaign_id: 1)
    def list_campaign_log_exports(campaign_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/campaigns/#{campaign_id}/exports"
        end
        CakemailApiClient::CampaignLogExportsResponse.from_json(json_object: response.body)
      end
    end

    # Export to CSV a campaign log.
    #
    # @param campaign_id [Integer]
    # @param description [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `link_id`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `log_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param create_campaign_log_export_request_description [String]
    # @param create_campaign_log_export_request_filter [String] Valid Terms:
    #  - `additional_info`
    #  - `link_id`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `log_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateCampaignLogExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.campaign_log_export_create(campaign_id: 1)
    def campaign_log_export_create(campaign_id:, description: nil, account_id: nil, filter: nil,
                                   create_campaign_log_export_request_description: nil, create_campaign_log_export_request_filter: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "description": description,
            "account_id": account_id,
            "filter": filter
          }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            description: create_campaign_log_export_request_description,
            filter: create_campaign_log_export_request_filter
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/campaigns/#{campaign_id}/exports"
        end
        CakemailApiClient::CreateCampaignLogExportResponse.from_json(json_object: response.body)
      end
    end

    # Returns the URL to download the exported CSV file.
    #
    # @param campaign_log_export_id [String]
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadCampaignLogExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.campaign_log_export_download(campaign_log_export_id: "campaign_log_export_id", campaign_id: 1)
    def campaign_log_export_download(campaign_log_export_id:, campaign_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/campaigns/#{campaign_log_export_id}/exports/#{campaign_id}/download"
        end
        CakemailApiClient::DownloadCampaignLogExportResponse.from_json(json_object: response.body)
      end
    end

    # Show all list logs exports
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListLogsExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_list_logs_exports(list_id: 1)
    def list_list_logs_exports(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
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
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/lists/#{list_id}/exports"
        end
        CakemailApiClient::ListLogsExportsResponse.from_json(json_object: response.body)
      end
    end

    # Export List Activity Logs to CSV.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param description [String]
    # @param filter [String] Valid Terms:
    #  - `additional_info`
    #  - `contact_id`
    #  - `email`
    #  - `uniques`
    #  - `group_by_contact`
    #  - `track_id`
    #  - `log_id`
    #  - `start_id`
    #  - `end_id`
    #  - `totals`
    #  - `type`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateListLogsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_logs_export_create(list_id: 1)
    def list_logs_export_create(list_id:, account_id: nil, description: nil, filter: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            description: description,
            filter: filter
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/lists/#{list_id}/exports"
        end
        CakemailApiClient::CreateListLogsExportResponse.from_json(json_object: response.body)
      end
    end

    # Returns the URL to download the exported CSV file.
    #
    # @param list_logs_export_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadListLogsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_logs_export_download(list_logs_export_id: "list_logs_export_id", list_id: 1)
    def list_logs_export_download(list_logs_export_id:, list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/logs/lists/#{list_logs_export_id}/exports/#{list_id}/download"
        end
        CakemailApiClient::DownloadListLogsExportResponse.from_json(json_object: response.body)
      end
    end
  end
end
