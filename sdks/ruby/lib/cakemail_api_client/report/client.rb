# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/list_stats_response"
require_relative "../types/campaign_stats_response"
require_relative "../types/campaign_links_stats_response"
require_relative "../types/account_stats_response"
require_relative "../types/action_stats_response"
require_relative "../types/list_campaigns_reports_exports_response"
require_relative "../types/create_campaigns_reports_export_response"
require_relative "../types/get_campaigns_reports_export_response"
require_relative "../types/delete_campaigns_reports_export_response"
require_relative "../types/download_campaigns_reports_export_response"
require "async"

module CakemailApiClient
  class ReportClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::ReportClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Get performance statistics for a list over a time period.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_list_stats(list_id: 1)
    def get_list_stats(list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/lists/#{list_id}"
      end
      CakemailApiClient::ListStatsResponse.from_json(json_object: response.body)
    end

    # Get detailed delivery and engagement statistics for a campaign.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_stats(campaign_id: 1)
    def get_campaign_stats(campaign_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns/#{campaign_id}"
      end
      CakemailApiClient::CampaignStatsResponse.from_json(json_object: response.body)
    end

    # Get click statistics for each tracked link in a campaign.
    #
    # @param campaign_id [Integer]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `unique`
    #  - `total`
    #  - `link`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignLinksStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_links_stats(campaign_id: 1)
    def get_campaign_links_stats(campaign_id:, start_time: nil, end_time: nil, account_id: nil, page: nil,
                                 per_page: nil, with_count: nil, sort: nil, request_options: nil)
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
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns/#{campaign_id}/links"
      end
      CakemailApiClient::CampaignLinksStatsResponse.from_json(json_object: response.body)
    end

    # Get performance statistics for your own account.
    #
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_self_account_stats
    def get_self_account_stats(start_time: nil, end_time: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "start_time": start_time,
          "end_time": end_time
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/accounts/self"
      end
      CakemailApiClient::AccountStatsResponse.from_json(json_object: response.body)
    end

    # Get performance statistics for a sub-account.
    #
    # @param account_id [Integer]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_account_stats(account_id: 1)
    def get_account_stats(account_id:, start_time: nil, end_time: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "start_time": start_time,
          "end_time": end_time
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/accounts/#{account_id}"
      end
      CakemailApiClient::AccountStatsResponse.from_json(json_object: response.body)
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActionStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_action_stats(workflow_id: "workflow_id", action_id: "action_id")
    def get_action_stats(workflow_id:, action_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/workflows/#{workflow_id}/actions/#{action_id}"
      end
      CakemailApiClient::ActionStatsResponse.from_json(json_object: response.body)
    end

    # List all campaign report export tasks.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `progress`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListCampaignsReportsExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_campaigns_reports_exports
    def list_campaigns_reports_exports(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil,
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
          "filter": filter
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports"
      end
      CakemailApiClient::ListCampaignsReportsExportsResponse.from_json(json_object: response.body)
    end

    # Create a new campaign report export to CSV.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param description [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateCampaignsReportsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_campaigns_reports_export
    def create_campaigns_reports_export(account_id: nil, description: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), description: description }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports"
      end
      CakemailApiClient::CreateCampaignsReportsExportResponse.from_json(json_object: response.body)
    end

    # Retrieve the details and status of a campaign report export task.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetCampaignsReportsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaigns_reports_export(export_id: "export_id")
    def get_campaigns_reports_export(export_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports/#{export_id}"
      end
      CakemailApiClient::GetCampaignsReportsExportResponse.from_json(json_object: response.body)
    end

    # Delete a campaign report export.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteCampaignsReportsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_campaigns_reports_export(export_id: "export_id")
    def delete_campaigns_reports_export(export_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports/#{export_id}"
      end
      CakemailApiClient::DeleteCampaignsReportsExportResponse.from_json(json_object: response.body)
    end

    # Get a download link for a completed campaign report export.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadCampaignsReportsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.download_campaigns_reports_export(export_id: "export_id")
    def download_campaigns_reports_export(export_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports/#{export_id}/download"
      end
      CakemailApiClient::DownloadCampaignsReportsExportResponse.from_json(json_object: response.body)
    end
  end

  class AsyncReportClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncReportClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Get performance statistics for a list over a time period.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_list_stats(list_id: 1)
    def get_list_stats(list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/lists/#{list_id}"
        end
        CakemailApiClient::ListStatsResponse.from_json(json_object: response.body)
      end
    end

    # Get detailed delivery and engagement statistics for a campaign.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_stats(campaign_id: 1)
    def get_campaign_stats(campaign_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns/#{campaign_id}"
        end
        CakemailApiClient::CampaignStatsResponse.from_json(json_object: response.body)
      end
    end

    # Get click statistics for each tracked link in a campaign.
    #
    # @param campaign_id [Integer]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `unique`
    #  - `total`
    #  - `link`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignLinksStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_links_stats(campaign_id: 1)
    def get_campaign_links_stats(campaign_id:, start_time: nil, end_time: nil, account_id: nil, page: nil,
                                 per_page: nil, with_count: nil, sort: nil, request_options: nil)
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
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns/#{campaign_id}/links"
        end
        CakemailApiClient::CampaignLinksStatsResponse.from_json(json_object: response.body)
      end
    end

    # Get performance statistics for your own account.
    #
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_self_account_stats
    def get_self_account_stats(start_time: nil, end_time: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "start_time": start_time,
            "end_time": end_time
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/accounts/self"
        end
        CakemailApiClient::AccountStatsResponse.from_json(json_object: response.body)
      end
    end

    # Get performance statistics for a sub-account.
    #
    # @param account_id [Integer]
    # @param start_time [Integer]
    # @param end_time [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_account_stats(account_id: 1)
    def get_account_stats(account_id:, start_time: nil, end_time: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "start_time": start_time,
            "end_time": end_time
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/accounts/#{account_id}"
        end
        CakemailApiClient::AccountStatsResponse.from_json(json_object: response.body)
      end
    end

    # @param workflow_id [String]
    # @param action_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActionStatsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_action_stats(workflow_id: "workflow_id", action_id: "action_id")
    def get_action_stats(workflow_id:, action_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/workflows/#{workflow_id}/actions/#{action_id}"
        end
        CakemailApiClient::ActionStatsResponse.from_json(json_object: response.body)
      end
    end

    # List all campaign report export tasks.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `progress`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListCampaignsReportsExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_campaigns_reports_exports
    def list_campaigns_reports_exports(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil,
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
            "filter": filter
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports"
        end
        CakemailApiClient::ListCampaignsReportsExportsResponse.from_json(json_object: response.body)
      end
    end

    # Create a new campaign report export to CSV.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param description [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateCampaignsReportsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_campaigns_reports_export
    def create_campaigns_reports_export(account_id: nil, description: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), description: description }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports"
        end
        CakemailApiClient::CreateCampaignsReportsExportResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the details and status of a campaign report export task.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetCampaignsReportsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaigns_reports_export(export_id: "export_id")
    def get_campaigns_reports_export(export_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports/#{export_id}"
        end
        CakemailApiClient::GetCampaignsReportsExportResponse.from_json(json_object: response.body)
      end
    end

    # Delete a campaign report export.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteCampaignsReportsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_campaigns_reports_export(export_id: "export_id")
    def delete_campaigns_reports_export(export_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports/#{export_id}"
        end
        CakemailApiClient::DeleteCampaignsReportsExportResponse.from_json(json_object: response.body)
      end
    end

    # Get a download link for a completed campaign report export.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadCampaignsReportsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.download_campaigns_reports_export(export_id: "export_id")
    def download_campaigns_reports_export(export_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/campaigns-exports/#{export_id}/download"
        end
        CakemailApiClient::DownloadCampaignsReportsExportResponse.from_json(json_object: response.body)
      end
    end
  end
end
