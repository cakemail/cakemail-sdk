# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/templates_response"
require_relative "../types/template_content"
require_relative "../types/template_created"
require_relative "../types/template_response"
require_relative "../types/delete_template_response"
require_relative "../types/patch_template_content"
require_relative "../types/patch_template_response"
require "async"

module CakemailApiClient
  class TemplateClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::TemplateClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all templates in the account. Results can be filtered by name
    #  and sorted by name or creation date.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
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
    # @return [CakemailApiClient::TemplatesResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_templates
    def list_templates(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, sort: nil,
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
        req.url "#{@request_client.get_url(request_options: request_options)}/templates"
      end
      CakemailApiClient::TemplatesResponse.from_json(json_object: response.body)
    end

    # Create a new email template with content (HTML, text, and/or JSON),
    #  a subject line, and optional tags for organization.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Name of the template
    # @param description [String] Description of the template
    # @param content [Hash] Content of the templateRequest of type CakemailApiClient::TemplateContent, as a Hash
    #   * :type (CakemailApiClient::TemplateTypeEnum)
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :json (Hash{String => Object})
    # @param tags [Array<String>] Tags to categorize the template
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TemplateCreated]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_template(name: "name", content: { type: HTML })
    def create_template(name:, content:, account_id: nil, description: nil, tags: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          description: description,
          content: content,
          tags: tags
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/templates"
      end
      CakemailApiClient::TemplateCreated.from_json(json_object: response.body)
    end

    # Retrieve the full details of a template, including its content
    #  (HTML, text, JSON), metadata, tags, and sharing configuration.
    #
    # @param template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_template(template_id: 1)
    def get_template(template_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/templates/#{template_id}"
      end
      CakemailApiClient::TemplateResponse.from_json(json_object: response.body)
    end

    # Delete a template. Campaigns that were created from this template
    #  are not affected — they retain their own copy of the content.
    #
    # @param template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_template(template_id: 1)
    def delete_template(template_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/templates/#{template_id}"
      end
      CakemailApiClient::DeleteTemplateResponse.from_json(json_object: response.body)
    end

    # Update a template's name, content, or description. All fields are
    #  optional — only provided fields are updated.
    #
    # @param template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Name of the template
    # @param description [String] Description of the template
    # @param content [Hash] Content of the templateRequest of type CakemailApiClient::PatchTemplateContent, as a Hash
    #   * :type (CakemailApiClient::TemplateTypeEnum)
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :json (Hash{String => Object})
    # @param tags [Array<String>] Tags to categorize the template
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_template(template_id: 1)
    def patch_template(template_id:, account_id: nil, name: nil, description: nil, content: nil, tags: nil,
                       request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          description: description,
          content: content,
          tags: tags
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/templates/#{template_id}"
      end
      CakemailApiClient::PatchTemplateResponse.from_json(json_object: response.body)
    end

    # Render a template's HTML content with merge tags replaced. Returns
    #  the final HTML as it would appear when used in a campaign.
    #
    # @param template_id [Integer]
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_template(template_id: 1)
    def render_template(template_id:, account_id: nil, request_options: nil)
      @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/templates/#{template_id}/render"
      end
    end
  end

  class AsyncTemplateClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncTemplateClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all templates in the account. Results can be filtered by name
    #  and sorted by name or creation date.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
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
    # @return [CakemailApiClient::TemplatesResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_templates
    def list_templates(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, sort: nil,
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
          req.url "#{@request_client.get_url(request_options: request_options)}/templates"
        end
        CakemailApiClient::TemplatesResponse.from_json(json_object: response.body)
      end
    end

    # Create a new email template with content (HTML, text, and/or JSON),
    #  a subject line, and optional tags for organization.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Name of the template
    # @param description [String] Description of the template
    # @param content [Hash] Content of the templateRequest of type CakemailApiClient::TemplateContent, as a Hash
    #   * :type (CakemailApiClient::TemplateTypeEnum)
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :json (Hash{String => Object})
    # @param tags [Array<String>] Tags to categorize the template
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TemplateCreated]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_template(name: "name", content: { type: HTML })
    def create_template(name:, content:, account_id: nil, description: nil, tags: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            description: description,
            content: content,
            tags: tags
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/templates"
        end
        CakemailApiClient::TemplateCreated.from_json(json_object: response.body)
      end
    end

    # Retrieve the full details of a template, including its content
    #  (HTML, text, JSON), metadata, tags, and sharing configuration.
    #
    # @param template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_template(template_id: 1)
    def get_template(template_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/templates/#{template_id}"
        end
        CakemailApiClient::TemplateResponse.from_json(json_object: response.body)
      end
    end

    # Delete a template. Campaigns that were created from this template
    #  are not affected — they retain their own copy of the content.
    #
    # @param template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_template(template_id: 1)
    def delete_template(template_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/templates/#{template_id}"
        end
        CakemailApiClient::DeleteTemplateResponse.from_json(json_object: response.body)
      end
    end

    # Update a template's name, content, or description. All fields are
    #  optional — only provided fields are updated.
    #
    # @param template_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Name of the template
    # @param description [String] Description of the template
    # @param content [Hash] Content of the templateRequest of type CakemailApiClient::PatchTemplateContent, as a Hash
    #   * :type (CakemailApiClient::TemplateTypeEnum)
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :json (Hash{String => Object})
    # @param tags [Array<String>] Tags to categorize the template
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchTemplateResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_template(template_id: 1)
    def patch_template(template_id:, account_id: nil, name: nil, description: nil, content: nil, tags: nil,
                       request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            description: description,
            content: content,
            tags: tags
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/templates/#{template_id}"
        end
        CakemailApiClient::PatchTemplateResponse.from_json(json_object: response.body)
      end
    end

    # Render a template's HTML content with merge tags replaced. Returns
    #  the final HTML as it would appear when used in a campaign.
    #
    # @param template_id [Integer]
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [Void]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_template(template_id: 1)
    def render_template(template_id:, account_id: nil, request_options: nil)
      Async do
        @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/templates/#{template_id}/render"
        end
      end
    end
  end
end
