# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/unified_forms_response"
require_relative "types/create_form_request_body"
require_relative "../types/unified_create_form_response"
require_relative "../types/unified_form_response"
require_relative "../types/delete_form_response"
require_relative "types/patch_form_request_body"
require_relative "../types/unified_patch_form_response"
require_relative "../types/render_form_response"
require_relative "../types/body_submit_form"
require_relative "../types/submit_form_response"
require_relative "../types/disable_form_response"
require_relative "../types/enable_form_response"
require "async"

module CakemailApiClient
  class FormClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::FormClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all forms in the account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `language`
    #  - `created_on`
    #  - `last_updated_on`
    #  - `list_id`
    #  - `status`
    #  - `enabled`
    #  - `updated_on`
    #  - `published_on`
    #  - `branding`
    # @param filter [String] Valid Terms:
    #  - `name`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedFormsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_forms
    def list_forms(account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil, filter: nil,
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
        req.url "#{@request_client.get_url(request_options: request_options)}/forms"
      end
      CakemailApiClient::UnifiedFormsResponse.from_json(json_object: response.body)
    end

    # Create a new form. The form must be published before it can accept submissions.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [CakemailApiClient::CreateForm, CakemailApiClient::CreateEnhancedForm] Form data - use 'type': 'basic' for basic forms or 'type': 'enhanced' for
    #  enhanced forms
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedCreateFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_form(request: { name: "name", content: {  }, list_id: 1, language: DA })
    def create_form(request:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/forms"
      end
      CakemailApiClient::UnifiedCreateFormResponse.from_json(json_object: response.body)
    end

    # Retrieve the full details of a form, including its configuration, submission
    #  URL, and publication status.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_form(form_id: "form_id")
    def get_form(form_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}"
      end
      CakemailApiClient::UnifiedFormResponse.from_json(json_object: response.body)
    end

    # Delete a form.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_form(form_id: "form_id")
    def delete_form(form_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}"
      end
      CakemailApiClient::DeleteFormResponse.from_json(json_object: response.body)
    end

    # Update a form's configuration. All fields are optional.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [CakemailApiClient::PatchForm, CakemailApiClient::PatchEnhancedForm] Form data - use 'type': 'basic' for basic forms or 'type': 'enhanced' for
    #  enhanced forms
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedPatchFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_form(form_id: "form_id", request: {  })
    def patch_form(form_id:, request:, account_id: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}"
      end
      CakemailApiClient::UnifiedPatchFormResponse.from_json(json_object: response.body)
    end

    # Publish a form, generating a public submission URL.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.publish_form(form_id: "form_id")
    def publish_form(form_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}/publish"
      end
      CakemailApiClient::UnifiedFormResponse.from_json(json_object: response.body)
    end

    # Render the form's HTML for preview.
    #
    # @param form_id [String]
    # @param published [Boolean] Render the published content of the form
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::RenderFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_form(form_id: "form_id")
    def render_form(form_id:, published: nil, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "published": published,
          "account_id": account_id
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}/render"
      end
      CakemailApiClient::RenderFormResponse.from_json(json_object: response.body)
    end

    # Submit data to a published form. Processes the submission and creates or updates
    #  the contact.
    #
    # @param token [String]
    # @param request [Hash] Request of type CakemailApiClient::BodySubmitForm, as a Hash
    #   * :email (String)
    #   * :language (CakemailApiClient::Languages)
    #   * :g_recaptcha_response (String)
    #   * :interests (Hash{String => Object})
    #   * :tags (Hash{String => Object})
    #   * :custom_attributes (Hash{String => Object})
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SubmitFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.submit_form(token: "token", request: { email: "email" })
    def submit_form(token:, request:, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/form_submission/#{token}"
      end
      CakemailApiClient::SubmitFormResponse.from_json(json_object: response.body)
    end

    # Disable a form, preventing it from accepting new submissions.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DisableFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.disable_form(form_id: "form_id")
    def disable_form(form_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}/disable"
      end
      CakemailApiClient::DisableFormResponse.from_json(json_object: response.body)
    end

    # Enable a form, allowing it to accept submissions.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EnableFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.enable_form(form_id: "form_id")
    def enable_form(form_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}/enable"
      end
      CakemailApiClient::EnableFormResponse.from_json(json_object: response.body)
    end
  end

  class AsyncFormClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncFormClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all forms in the account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `language`
    #  - `created_on`
    #  - `last_updated_on`
    #  - `list_id`
    #  - `status`
    #  - `enabled`
    #  - `updated_on`
    #  - `published_on`
    #  - `branding`
    # @param filter [String] Valid Terms:
    #  - `name`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedFormsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_forms
    def list_forms(account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil, filter: nil,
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
          req.url "#{@request_client.get_url(request_options: request_options)}/forms"
        end
        CakemailApiClient::UnifiedFormsResponse.from_json(json_object: response.body)
      end
    end

    # Create a new form. The form must be published before it can accept submissions.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [CakemailApiClient::CreateForm, CakemailApiClient::CreateEnhancedForm] Form data - use 'type': 'basic' for basic forms or 'type': 'enhanced' for
    #  enhanced forms
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedCreateFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_form(request: { name: "name", content: {  }, list_id: 1, language: DA })
    def create_form(request:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/forms"
        end
        CakemailApiClient::UnifiedCreateFormResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the full details of a form, including its configuration, submission
    #  URL, and publication status.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_form(form_id: "form_id")
    def get_form(form_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}"
        end
        CakemailApiClient::UnifiedFormResponse.from_json(json_object: response.body)
      end
    end

    # Delete a form.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_form(form_id: "form_id")
    def delete_form(form_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}"
        end
        CakemailApiClient::DeleteFormResponse.from_json(json_object: response.body)
      end
    end

    # Update a form's configuration. All fields are optional.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [CakemailApiClient::PatchForm, CakemailApiClient::PatchEnhancedForm] Form data - use 'type': 'basic' for basic forms or 'type': 'enhanced' for
    #  enhanced forms
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedPatchFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_form(form_id: "form_id", request: {  })
    def patch_form(form_id:, request:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}"
        end
        CakemailApiClient::UnifiedPatchFormResponse.from_json(json_object: response.body)
      end
    end

    # Publish a form, generating a public submission URL.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnifiedFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.publish_form(form_id: "form_id")
    def publish_form(form_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}/publish"
        end
        CakemailApiClient::UnifiedFormResponse.from_json(json_object: response.body)
      end
    end

    # Render the form's HTML for preview.
    #
    # @param form_id [String]
    # @param published [Boolean] Render the published content of the form
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::RenderFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_form(form_id: "form_id")
    def render_form(form_id:, published: nil, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "published": published,
            "account_id": account_id
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}/render"
        end
        CakemailApiClient::RenderFormResponse.from_json(json_object: response.body)
      end
    end

    # Submit data to a published form. Processes the submission and creates or updates
    #  the contact.
    #
    # @param token [String]
    # @param request [Hash] Request of type CakemailApiClient::BodySubmitForm, as a Hash
    #   * :email (String)
    #   * :language (CakemailApiClient::Languages)
    #   * :g_recaptcha_response (String)
    #   * :interests (Hash{String => Object})
    #   * :tags (Hash{String => Object})
    #   * :custom_attributes (Hash{String => Object})
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SubmitFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.submit_form(token: "token", request: { email: "email" })
    def submit_form(token:, request:, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/form_submission/#{token}"
        end
        CakemailApiClient::SubmitFormResponse.from_json(json_object: response.body)
      end
    end

    # Disable a form, preventing it from accepting new submissions.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DisableFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.disable_form(form_id: "form_id")
    def disable_form(form_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}/disable"
        end
        CakemailApiClient::DisableFormResponse.from_json(json_object: response.body)
      end
    end

    # Enable a form, allowing it to accept submissions.
    #
    # @param form_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::EnableFormResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.enable_form(form_id: "form_id")
    def enable_form(form_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/forms/#{form_id}/enable"
        end
        CakemailApiClient::EnableFormResponse.from_json(json_object: response.body)
      end
    end
  end
end
