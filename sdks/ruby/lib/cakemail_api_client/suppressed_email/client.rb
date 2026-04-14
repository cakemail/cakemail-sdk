# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/suppressed_emails_response"
require_relative "../types/create_suppressed_email_response"
require_relative "../types/delete_suppressed_email_response"
require_relative "../types/list_suppressed_emails_exports_response"
require_relative "../types/create_suppressed_emails_export_response"
require_relative "../types/get_suppressed_emails_export_response"
require_relative "../types/delete_suppressed_emails_export_response"
require_relative "../types/download_suppressed_emails_export_response"
require "async"

module CakemailApiClient
  class SuppressedEmailClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::SuppressedEmailClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all suppressed email addresses in the account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `email`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuppressedEmailsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_suppressed_emails
    def list_suppressed_emails(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil,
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
        req.url "#{@request_client.get_url(request_options: request_options)}/suppressed-emails"
      end
      CakemailApiClient::SuppressedEmailsResponse.from_json(json_object: response.body)
    end

    # Add an email address to the suppression list. Suppressed addresses
    #  are blocked from receiving any messages across all lists.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String] Full email, a local part wildcard or a domain wildcard.  Examples:
    #  *@hotmail.com, john@*, john@hotmail.com
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSuppressedEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_suppressed_email(email: "email")
    def create_suppressed_email(email:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), email: email }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/suppressed-emails"
      end
      CakemailApiClient::CreateSuppressedEmailResponse.from_json(json_object: response.body)
    end

    # Remove an email address from the suppression list,
    #  allowing it to receive messages again.
    #
    # @param email [String] Full email, a local part wildcard or a domain wildcard. Examples: *@domain.com,
    #  john@*, john@domain.com
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSuppressedEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_suppressed_email(email: "email")
    def delete_suppressed_email(email:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/suppressed-emails/#{email}"
      end
      CakemailApiClient::DeleteSuppressedEmailResponse.from_json(json_object: response.body)
    end

    # Show all Suppressed Emails Export.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListSuppressedEmailsExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_suppressed_emails_export
    def list_suppressed_emails_export(account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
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
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports"
      end
      CakemailApiClient::ListSuppressedEmailsExportsResponse.from_json(json_object: response.body)
    end

    # Create a Suppressed Emails Export to a CSV file.
    #
    # @param description [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSuppressedEmailsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_suppressed_emails_export
    def create_suppressed_emails_export(description: nil, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "description": description,
          "account_id": account_id
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports"
      end
      CakemailApiClient::CreateSuppressedEmailsExportResponse.from_json(json_object: response.body)
    end

    # Show a Suppressed Emails Export.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetSuppressedEmailsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_suppressed_emails_export(export_id: "export_id")
    def get_suppressed_emails_export(export_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports/#{export_id}"
      end
      CakemailApiClient::GetSuppressedEmailsExportResponse.from_json(json_object: response.body)
    end

    # Delete a Suppressed Emails Export.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSuppressedEmailsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_suppressed_emails_export(export_id: "export_id")
    def delete_suppressed_emails_export(export_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports/#{export_id}"
      end
      CakemailApiClient::DeleteSuppressedEmailsExportResponse.from_json(json_object: response.body)
    end

    # Returns the URL to download the exported CSV file.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadSuppressedEmailsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.suppressed_emails_export_download(export_id: "export_id")
    def suppressed_emails_export_download(export_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports/#{export_id}/download"
      end
      CakemailApiClient::DownloadSuppressedEmailsExportResponse.from_json(json_object: response.body)
    end
  end

  class AsyncSuppressedEmailClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncSuppressedEmailClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all suppressed email addresses in the account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `email`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuppressedEmailsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_suppressed_emails
    def list_suppressed_emails(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil,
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
          req.url "#{@request_client.get_url(request_options: request_options)}/suppressed-emails"
        end
        CakemailApiClient::SuppressedEmailsResponse.from_json(json_object: response.body)
      end
    end

    # Add an email address to the suppression list. Suppressed addresses
    #  are blocked from receiving any messages across all lists.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String] Full email, a local part wildcard or a domain wildcard.  Examples:
    #  *@hotmail.com, john@*, john@hotmail.com
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSuppressedEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_suppressed_email(email: "email")
    def create_suppressed_email(email:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), email: email }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/suppressed-emails"
        end
        CakemailApiClient::CreateSuppressedEmailResponse.from_json(json_object: response.body)
      end
    end

    # Remove an email address from the suppression list,
    #  allowing it to receive messages again.
    #
    # @param email [String] Full email, a local part wildcard or a domain wildcard. Examples: *@domain.com,
    #  john@*, john@domain.com
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSuppressedEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_suppressed_email(email: "email")
    def delete_suppressed_email(email:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/suppressed-emails/#{email}"
        end
        CakemailApiClient::DeleteSuppressedEmailResponse.from_json(json_object: response.body)
      end
    end

    # Show all Suppressed Emails Export.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListSuppressedEmailsExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_suppressed_emails_export
    def list_suppressed_emails_export(account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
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
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports"
        end
        CakemailApiClient::ListSuppressedEmailsExportsResponse.from_json(json_object: response.body)
      end
    end

    # Create a Suppressed Emails Export to a CSV file.
    #
    # @param description [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSuppressedEmailsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_suppressed_emails_export
    def create_suppressed_emails_export(description: nil, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "description": description,
            "account_id": account_id
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports"
        end
        CakemailApiClient::CreateSuppressedEmailsExportResponse.from_json(json_object: response.body)
      end
    end

    # Show a Suppressed Emails Export.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetSuppressedEmailsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_suppressed_emails_export(export_id: "export_id")
    def get_suppressed_emails_export(export_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports/#{export_id}"
        end
        CakemailApiClient::GetSuppressedEmailsExportResponse.from_json(json_object: response.body)
      end
    end

    # Delete a Suppressed Emails Export.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSuppressedEmailsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_suppressed_emails_export(export_id: "export_id")
    def delete_suppressed_emails_export(export_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports/#{export_id}"
        end
        CakemailApiClient::DeleteSuppressedEmailsExportResponse.from_json(json_object: response.body)
      end
    end

    # Returns the URL to download the exported CSV file.
    #
    # @param export_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadSuppressedEmailsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.suppressed_emails_export_download(export_id: "export_id")
    def suppressed_emails_export_download(export_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/reports/suppressed-emails-exports/#{export_id}/download"
        end
        CakemailApiClient::DownloadSuppressedEmailsExportResponse.from_json(json_object: response.body)
      end
    end
  end
end
