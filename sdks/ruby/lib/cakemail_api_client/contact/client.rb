# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/add_interests_to_multiple_contacts_response"
require_relative "../types/contacts_response"
require_relative "../types/double_opt_in"
require_relative "../types/custom_attribute"
require_relative "../types/create_contact_response"
require_relative "../types/tag_multiple_contacts_response"
require_relative "../types/untag_multiple_contacts_response"
require_relative "../types/contact_response"
require_relative "../types/delete_contact_response"
require_relative "../types/patch_contact_response"
require_relative "../types/contact_status"
require_relative "../types/import_contact_data"
require_relative "../types/import_contacts_response"
require_relative "../types/unsubscribe_contact_response"
require_relative "../types/tags"
require_relative "../types/tag_contact_response"
require_relative "../types/untag_contact_response"
require_relative "../types/remove_interests_from_multiple_contacts_response"
require_relative "../types/contacts_exports_response"
require_relative "../types/create_contacts_export_response"
require_relative "../types/contacts_export_response"
require_relative "../types/contacts_export_delete_response"
require_relative "../types/download_contacts_export_response"
require "async"

module CakemailApiClient
  class ContactClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::ContactClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Add interests to multiple contacts at once. Contacts can be specified
    #  by ID list or by a filter query. Interests are used for preference-based
    #  segmentation.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param interests [Array<String>]
    # @param contact_ids [Array<Integer>]
    # @param query [String]
    # @param fiql [String]
    # @param json [Hash{String => Object}]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AddInterestsToMultipleContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.add_interests_to_contacts(list_id: 1, interests: ["interests"])
    def add_interests_to_contacts(list_id:, interests:, account_id: nil, contact_ids: nil, query: nil, fiql: nil,
                                  json: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          interests: interests,
          contact_ids: contact_ids,
          query: query,
          fiql: fiql,
          json: json
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/add-interests"
      end
      CakemailApiClient::AddInterestsToMultipleContactsResponse.from_json(json_object: response.body)
    end

    # List all contacts in a list with pagination. Supports filtering by
    #  contact attributes using SQL-like queries, FIQL, or JSON query format.
    #  Results can be sorted by email, status, or subscription date.
    #
    # @param list_id [Integer]
    # @param query [String] SQL selection query (only use one of query, fiql and json)
    # @param json [String] JSON selection expression (only use one of query, fiql and json)
    # @param cursor [String] Cursor pagination
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `email`
    #  - `status`
    #  - `subscribed_on`
    #  - `last_bounce_type`
    #  - `bounces_count`
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `email`
    #  - `tags`
    #  - `interests`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param fiql [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_contacts_of_list(list_id: 1)
    def list_contacts_of_list(list_id:, query: nil, json: nil, cursor: nil, account_id: nil, page: nil, per_page: nil,
                              with_count: nil, sort: nil, filter: nil, fiql: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "query": query,
          "json": json,
          "cursor": cursor,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "sort": sort,
          "filter": filter,
          "fiql": fiql
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts"
      end
      CakemailApiClient::ContactsResponse.from_json(json_object: response.body)
    end

    # Add a single contact to a list. Optionally trigger a double opt-in
    #  confirmation email. If the contact already exists and is unsubscribed,
    #  set `resubscribe` to true to re-activate them.
    #
    # @param list_id [Integer]
    # @param send_double_opt_in [CakemailApiClient::DoubleOptIn]
    # @param resubscribe [Boolean]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String] Contact's email address
    # @param custom_attributes [Array<Hash>] Custom attributes to set on the contactRequest of type Array<CakemailApiClient::CustomAttribute>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_contact(list_id: 1, email: "email")
    def create_contact(list_id:, email:, send_double_opt_in: nil, resubscribe: nil, account_id: nil,
                       custom_attributes: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "send_double_opt_in": send_double_opt_in,
          "resubscribe": resubscribe,
          "account_id": account_id
        }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          email: email,
          custom_attributes: custom_attributes
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts"
      end
      CakemailApiClient::CreateContactResponse.from_json(json_object: response.body)
    end

    # List contacts matching a segment's filter criteria. The segment's query
    #  is combined with any additional filters provided in the request.
    #
    # @param segment_id [Integer]
    # @param list_id [Integer]
    # @param query [String] SQL selection query (only use one of query, fiql and json)
    # @param json [String] JSON selection expression (only use one of query, fiql and json)
    # @param cursor [String] Cursor pagination
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `email`
    #  - `status`
    #  - `subscribed_on`
    #  - `last_bounce_type`
    #  - `bounces_count`
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `email`
    #  - `tags`
    #  - `interests`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param fiql [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_contacts_of_segment(segment_id: 1, list_id: 1)
    def list_contacts_of_segment(segment_id:, list_id:, query: nil, json: nil, cursor: nil, account_id: nil, page: nil,
                                 per_page: nil, with_count: nil, sort: nil, filter: nil, fiql: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "query": query,
          "json": json,
          "cursor": cursor,
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "sort": sort,
          "filter": filter,
          "fiql": fiql
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{segment_id}/segments/#{list_id}/contacts"
      end
      CakemailApiClient::ContactsResponse.from_json(json_object: response.body)
    end

    # Add tags to multiple contacts at once. Contacts can be specified by
    #  ID list or by a filter query.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param tags [Array<String>]
    # @param contact_ids [Array<Integer>]
    # @param query [String] SQL-like expression
    # @param fiql [String]
    # @param json [Hash{String => Object}]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TagMultipleContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.tag_multiple_contacts(list_id: 1, tags: ["tags"])
    def tag_multiple_contacts(list_id:, tags:, account_id: nil, contact_ids: nil, query: nil, fiql: nil, json: nil,
                              request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          tags: tags,
          contact_ids: contact_ids,
          query: query,
          fiql: fiql,
          json: json
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/tag"
      end
      CakemailApiClient::TagMultipleContactsResponse.from_json(json_object: response.body)
    end

    # Remove tags from multiple contacts at once. Contacts can be specified
    #  by ID list or by a filter query.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param tags [Array<String>]
    # @param contact_ids [Array<Integer>]
    # @param query [String] SQL-like expression
    # @param fiql [String]
    # @param json [Hash{String => Object}]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UntagMultipleContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.untag_multiple_contacts(list_id: 1, tags: ["tags"])
    def untag_multiple_contacts(list_id:, tags:, account_id: nil, contact_ids: nil, query: nil, fiql: nil, json: nil,
                                request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          tags: tags,
          contact_ids: contact_ids,
          query: query,
          fiql: fiql,
          json: json
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/untag"
      end
      CakemailApiClient::UntagMultipleContactsResponse.from_json(json_object: response.body)
    end

    # Retrieve the full details of a contact, including email, subscription
    #  status, custom attributes, tags, and interests.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_contact(list_id: 1, contact_id: 1)
    def get_contact(list_id:, contact_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}"
      end
      CakemailApiClient::ContactResponse.from_json(json_object: response.body)
    end

    # Delete a contact from a list. The contact's data is permanently removed.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_contact(list_id: 1, contact_id: 1)
    def delete_contact(list_id:, contact_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}"
      end
      CakemailApiClient::DeleteContactResponse.from_json(json_object: response.body)
    end

    # Update a contact's email, custom attributes, tags, or interests. All
    #  fields are optional — only provided fields are updated. Tags and
    #  interests are replaced with the provided values.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String] Contact's email address
    # @param custom_attributes [Array<Hash>] Custom attributes to set on the contactRequest of type Array<CakemailApiClient::CustomAttribute>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param interests [Array<String>] Interests to assign to the contact
    # @param tags [Array<String>] Tags to assign to the contact
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_contact(list_id: 1, contact_id: 1)
    def patch_contact(list_id:, contact_id:, account_id: nil, email: nil, custom_attributes: nil, interests: nil,
                      tags: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          email: email,
          custom_attributes: custom_attributes,
          interests: interests,
          tags: tags
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}"
      end
      CakemailApiClient::PatchContactResponse.from_json(json_object: response.body)
    end

    # Synchronize your own list with Cakemail by importing to your active,
    #  unsubscribed or delete contacts.
    #
    # @param list_id [Integer]
    # @param send_double_opt_in [CakemailApiClient::DoubleOptIn]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param import_to [CakemailApiClient::ContactStatus] Status to assign to imported contacts
    # @param contact_details [Boolean] Include detailed contact information in the response. When false, returns only
    #  ID and email.
    # @param contacts [Array<Hash>] List of contacts to importRequest of type Array<CakemailApiClient::ImportContactData>, as a Hash
    #   * :email (String)
    #   * :custom_attributes (Array<CakemailApiClient::CustomAttribute>)
    #   * :tags (Array<String>)
    #   * :interests (Array<String>)
    # @param resubscribe [Boolean] Resubscribe previously unsubscribed contacts
    # @param remove_tags [Boolean] Tags are removed if omitted.
    # @param remove_interests [Boolean] Interests are removed if omitted.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ImportContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.import_contacts(list_id: 1, contacts: [{ email: "email" }])
    def import_contacts(list_id:, contacts:, send_double_opt_in: nil, account_id: nil, import_to: nil,
                        contact_details: nil, resubscribe: nil, remove_tags: nil, remove_interests: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "send_double_opt_in": send_double_opt_in,
          "account_id": account_id
        }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          import_to: import_to,
          contact_details: contact_details,
          contacts: contacts,
          resubscribe: resubscribe,
          remove_tags: remove_tags,
          remove_interests: remove_interests
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/import-contacts"
      end
      CakemailApiClient::ImportContactsResponse.from_json(json_object: response.body)
    end

    # Unsubscribe a contact from a list. The contact remains in the list
    #  but will no longer receive campaigns.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnsubscribeContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unsubscribe_contact(list_id: 1, contact_id: 1)
    def unsubscribe_contact(list_id:, contact_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}/unsubscribe"
      end
      CakemailApiClient::UnsubscribeContactResponse.from_json(json_object: response.body)
    end

    # Add tags to a single contact. Deprecated — use the bulk tag endpoint instead.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::Tags, as a Hash
    #   * :tags (Array<String>)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TagContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.tag_contact(
    #    list_id: 1,
    #    contact_id: 1,
    #    request: { tags: ["tags"] }
    #  )
    def tag_contact(list_id:, contact_id:, request:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}/tag"
      end
      CakemailApiClient::TagContactResponse.from_json(json_object: response.body)
    end

    # Remove tags from a single contact. Deprecated — use the bulk untag endpoint
    #  instead.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::Tags, as a Hash
    #   * :tags (Array<String>)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UntagContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.untag_contact(
    #    list_id: 1,
    #    contact_id: 1,
    #    request: { tags: ["tags"] }
    #  )
    def untag_contact(list_id:, contact_id:, request:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}/untag"
      end
      CakemailApiClient::UntagContactResponse.from_json(json_object: response.body)
    end

    # Remove interests from multiple contacts at once. Contacts can be
    #  specified by ID list or by a filter query.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param interests [Array<String>]
    # @param contact_ids [Array<Integer>]
    # @param query [String]
    # @param fiql [String]
    # @param json [Hash{String => Object}]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::RemoveInterestsFromMultipleContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.remove_interests_from_contacts(list_id: 1, interests: ["interests"])
    def remove_interests_from_contacts(list_id:, interests:, account_id: nil, contact_ids: nil, query: nil, fiql: nil,
                                       json: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          interests: interests,
          contact_ids: contact_ids,
          query: query,
          fiql: fiql,
          json: json
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/remove-interests"
      end
      CakemailApiClient::RemoveInterestsFromMultipleContactsResponse.from_json(json_object: response.body)
    end

    # Show all Contacts Exports.
    #
    # @param list_id [Integer]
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
    #  - `status`
    #  - `progress`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_contacts_exports(list_id: 1)
    def list_contacts_exports(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil,
                              filter: nil, request_options: nil)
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
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/exports"
      end
      CakemailApiClient::ContactsExportsResponse.from_json(json_object: response.body)
    end

    # Create a Contacts Export to a CSV file.
    #
    # @param list_id [Integer]
    # @param description [String]
    # @param query [String]
    # @param json [String]
    # @param segment_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `email`
    #  - `tags`
    #  - `interests`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param fiql [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateContactsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.export_contacts(list_id: 1)
    def export_contacts(list_id:, description: nil, query: nil, json: nil, segment_id: nil, account_id: nil,
                        filter: nil, fiql: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "description": description,
          "query": query,
          "json": json,
          "segment_id": segment_id,
          "account_id": account_id,
          "filter": filter,
          "fiql": fiql
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/exports"
      end
      CakemailApiClient::CreateContactsExportResponse.from_json(json_object: response.body)
    end

    # Show a Contacts Export.
    #
    # @param export_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_contacts_export(export_id: "export_id", list_id: 1)
    def get_contacts_export(export_id:, list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{export_id}/exports/#{list_id}"
      end
      CakemailApiClient::ContactsExportResponse.from_json(json_object: response.body)
    end

    # Delete a Contacts Export.
    #
    # @param export_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsExportDeleteResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_contacts_export(export_id: "export_id", list_id: 1)
    def delete_contacts_export(export_id:, list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{export_id}/exports/#{list_id}"
      end
      CakemailApiClient::ContactsExportDeleteResponse.from_json(json_object: response.body)
    end

    # Download a Contacts Export.
    #
    # @param export_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadContactsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.download_contacts_export(export_id: "export_id", list_id: 1)
    def download_contacts_export(export_id:, list_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{export_id}/exports/#{list_id}/download"
      end
      CakemailApiClient::DownloadContactsExportResponse.from_json(json_object: response.body)
    end
  end

  class AsyncContactClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncContactClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Add interests to multiple contacts at once. Contacts can be specified
    #  by ID list or by a filter query. Interests are used for preference-based
    #  segmentation.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param interests [Array<String>]
    # @param contact_ids [Array<Integer>]
    # @param query [String]
    # @param fiql [String]
    # @param json [Hash{String => Object}]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AddInterestsToMultipleContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.add_interests_to_contacts(list_id: 1, interests: ["interests"])
    def add_interests_to_contacts(list_id:, interests:, account_id: nil, contact_ids: nil, query: nil, fiql: nil,
                                  json: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            interests: interests,
            contact_ids: contact_ids,
            query: query,
            fiql: fiql,
            json: json
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/add-interests"
        end
        CakemailApiClient::AddInterestsToMultipleContactsResponse.from_json(json_object: response.body)
      end
    end

    # List all contacts in a list with pagination. Supports filtering by
    #  contact attributes using SQL-like queries, FIQL, or JSON query format.
    #  Results can be sorted by email, status, or subscription date.
    #
    # @param list_id [Integer]
    # @param query [String] SQL selection query (only use one of query, fiql and json)
    # @param json [String] JSON selection expression (only use one of query, fiql and json)
    # @param cursor [String] Cursor pagination
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `email`
    #  - `status`
    #  - `subscribed_on`
    #  - `last_bounce_type`
    #  - `bounces_count`
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `email`
    #  - `tags`
    #  - `interests`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param fiql [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_contacts_of_list(list_id: 1)
    def list_contacts_of_list(list_id:, query: nil, json: nil, cursor: nil, account_id: nil, page: nil, per_page: nil,
                              with_count: nil, sort: nil, filter: nil, fiql: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "query": query,
            "json": json,
            "cursor": cursor,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "sort": sort,
            "filter": filter,
            "fiql": fiql
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts"
        end
        CakemailApiClient::ContactsResponse.from_json(json_object: response.body)
      end
    end

    # Add a single contact to a list. Optionally trigger a double opt-in
    #  confirmation email. If the contact already exists and is unsubscribed,
    #  set `resubscribe` to true to re-activate them.
    #
    # @param list_id [Integer]
    # @param send_double_opt_in [CakemailApiClient::DoubleOptIn]
    # @param resubscribe [Boolean]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String] Contact's email address
    # @param custom_attributes [Array<Hash>] Custom attributes to set on the contactRequest of type Array<CakemailApiClient::CustomAttribute>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_contact(list_id: 1, email: "email")
    def create_contact(list_id:, email:, send_double_opt_in: nil, resubscribe: nil, account_id: nil,
                       custom_attributes: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "send_double_opt_in": send_double_opt_in,
            "resubscribe": resubscribe,
            "account_id": account_id
          }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            email: email,
            custom_attributes: custom_attributes
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts"
        end
        CakemailApiClient::CreateContactResponse.from_json(json_object: response.body)
      end
    end

    # List contacts matching a segment's filter criteria. The segment's query
    #  is combined with any additional filters provided in the request.
    #
    # @param segment_id [Integer]
    # @param list_id [Integer]
    # @param query [String] SQL selection query (only use one of query, fiql and json)
    # @param json [String] JSON selection expression (only use one of query, fiql and json)
    # @param cursor [String] Cursor pagination
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `id`
    #  - `email`
    #  - `status`
    #  - `subscribed_on`
    #  - `last_bounce_type`
    #  - `bounces_count`
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `email`
    #  - `tags`
    #  - `interests`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param fiql [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_contacts_of_segment(segment_id: 1, list_id: 1)
    def list_contacts_of_segment(segment_id:, list_id:, query: nil, json: nil, cursor: nil, account_id: nil, page: nil,
                                 per_page: nil, with_count: nil, sort: nil, filter: nil, fiql: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "query": query,
            "json": json,
            "cursor": cursor,
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "sort": sort,
            "filter": filter,
            "fiql": fiql
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{segment_id}/segments/#{list_id}/contacts"
        end
        CakemailApiClient::ContactsResponse.from_json(json_object: response.body)
      end
    end

    # Add tags to multiple contacts at once. Contacts can be specified by
    #  ID list or by a filter query.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param tags [Array<String>]
    # @param contact_ids [Array<Integer>]
    # @param query [String] SQL-like expression
    # @param fiql [String]
    # @param json [Hash{String => Object}]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TagMultipleContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.tag_multiple_contacts(list_id: 1, tags: ["tags"])
    def tag_multiple_contacts(list_id:, tags:, account_id: nil, contact_ids: nil, query: nil, fiql: nil, json: nil,
                              request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            tags: tags,
            contact_ids: contact_ids,
            query: query,
            fiql: fiql,
            json: json
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/tag"
        end
        CakemailApiClient::TagMultipleContactsResponse.from_json(json_object: response.body)
      end
    end

    # Remove tags from multiple contacts at once. Contacts can be specified
    #  by ID list or by a filter query.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param tags [Array<String>]
    # @param contact_ids [Array<Integer>]
    # @param query [String] SQL-like expression
    # @param fiql [String]
    # @param json [Hash{String => Object}]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UntagMultipleContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.untag_multiple_contacts(list_id: 1, tags: ["tags"])
    def untag_multiple_contacts(list_id:, tags:, account_id: nil, contact_ids: nil, query: nil, fiql: nil, json: nil,
                                request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            tags: tags,
            contact_ids: contact_ids,
            query: query,
            fiql: fiql,
            json: json
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/untag"
        end
        CakemailApiClient::UntagMultipleContactsResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the full details of a contact, including email, subscription
    #  status, custom attributes, tags, and interests.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_contact(list_id: 1, contact_id: 1)
    def get_contact(list_id:, contact_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}"
        end
        CakemailApiClient::ContactResponse.from_json(json_object: response.body)
      end
    end

    # Delete a contact from a list. The contact's data is permanently removed.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_contact(list_id: 1, contact_id: 1)
    def delete_contact(list_id:, contact_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}"
        end
        CakemailApiClient::DeleteContactResponse.from_json(json_object: response.body)
      end
    end

    # Update a contact's email, custom attributes, tags, or interests. All
    #  fields are optional — only provided fields are updated. Tags and
    #  interests are replaced with the provided values.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String] Contact's email address
    # @param custom_attributes [Array<Hash>] Custom attributes to set on the contactRequest of type Array<CakemailApiClient::CustomAttribute>, as a Hash
    #   * :name (String)
    #   * :value (String)
    # @param interests [Array<String>] Interests to assign to the contact
    # @param tags [Array<String>] Tags to assign to the contact
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_contact(list_id: 1, contact_id: 1)
    def patch_contact(list_id:, contact_id:, account_id: nil, email: nil, custom_attributes: nil, interests: nil,
                      tags: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            email: email,
            custom_attributes: custom_attributes,
            interests: interests,
            tags: tags
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}"
        end
        CakemailApiClient::PatchContactResponse.from_json(json_object: response.body)
      end
    end

    # Synchronize your own list with Cakemail by importing to your active,
    #  unsubscribed or delete contacts.
    #
    # @param list_id [Integer]
    # @param send_double_opt_in [CakemailApiClient::DoubleOptIn]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param import_to [CakemailApiClient::ContactStatus] Status to assign to imported contacts
    # @param contact_details [Boolean] Include detailed contact information in the response. When false, returns only
    #  ID and email.
    # @param contacts [Array<Hash>] List of contacts to importRequest of type Array<CakemailApiClient::ImportContactData>, as a Hash
    #   * :email (String)
    #   * :custom_attributes (Array<CakemailApiClient::CustomAttribute>)
    #   * :tags (Array<String>)
    #   * :interests (Array<String>)
    # @param resubscribe [Boolean] Resubscribe previously unsubscribed contacts
    # @param remove_tags [Boolean] Tags are removed if omitted.
    # @param remove_interests [Boolean] Interests are removed if omitted.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ImportContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.import_contacts(list_id: 1, contacts: [{ email: "email" }])
    def import_contacts(list_id:, contacts:, send_double_opt_in: nil, account_id: nil, import_to: nil,
                        contact_details: nil, resubscribe: nil, remove_tags: nil, remove_interests: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "send_double_opt_in": send_double_opt_in,
            "account_id": account_id
          }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            import_to: import_to,
            contact_details: contact_details,
            contacts: contacts,
            resubscribe: resubscribe,
            remove_tags: remove_tags,
            remove_interests: remove_interests
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/import-contacts"
        end
        CakemailApiClient::ImportContactsResponse.from_json(json_object: response.body)
      end
    end

    # Unsubscribe a contact from a list. The contact remains in the list
    #  but will no longer receive campaigns.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnsubscribeContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unsubscribe_contact(list_id: 1, contact_id: 1)
    def unsubscribe_contact(list_id:, contact_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}/unsubscribe"
        end
        CakemailApiClient::UnsubscribeContactResponse.from_json(json_object: response.body)
      end
    end

    # Add tags to a single contact. Deprecated — use the bulk tag endpoint instead.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::Tags, as a Hash
    #   * :tags (Array<String>)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TagContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.tag_contact(
    #    list_id: 1,
    #    contact_id: 1,
    #    request: { tags: ["tags"] }
    #  )
    def tag_contact(list_id:, contact_id:, request:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}/tag"
        end
        CakemailApiClient::TagContactResponse.from_json(json_object: response.body)
      end
    end

    # Remove tags from a single contact. Deprecated — use the bulk untag endpoint
    #  instead.
    #
    # @param list_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::Tags, as a Hash
    #   * :tags (Array<String>)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UntagContactResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.untag_contact(
    #    list_id: 1,
    #    contact_id: 1,
    #    request: { tags: ["tags"] }
    #  )
    def untag_contact(list_id:, contact_id:, request:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/#{contact_id}/untag"
        end
        CakemailApiClient::UntagContactResponse.from_json(json_object: response.body)
      end
    end

    # Remove interests from multiple contacts at once. Contacts can be
    #  specified by ID list or by a filter query.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param interests [Array<String>]
    # @param contact_ids [Array<Integer>]
    # @param query [String]
    # @param fiql [String]
    # @param json [Hash{String => Object}]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::RemoveInterestsFromMultipleContactsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.remove_interests_from_contacts(list_id: 1, interests: ["interests"])
    def remove_interests_from_contacts(list_id:, interests:, account_id: nil, contact_ids: nil, query: nil, fiql: nil,
                                       json: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            interests: interests,
            contact_ids: contact_ids,
            query: query,
            fiql: fiql,
            json: json
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/contacts/remove-interests"
        end
        CakemailApiClient::RemoveInterestsFromMultipleContactsResponse.from_json(json_object: response.body)
      end
    end

    # Show all Contacts Exports.
    #
    # @param list_id [Integer]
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
    #  - `status`
    #  - `progress`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsExportsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_contacts_exports(list_id: 1)
    def list_contacts_exports(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil,
                              filter: nil, request_options: nil)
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
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/exports"
        end
        CakemailApiClient::ContactsExportsResponse.from_json(json_object: response.body)
      end
    end

    # Create a Contacts Export to a CSV file.
    #
    # @param list_id [Integer]
    # @param description [String]
    # @param query [String]
    # @param json [String]
    # @param segment_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `email`
    #  - `tags`
    #  - `interests`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param fiql [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateContactsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.export_contacts(list_id: 1)
    def export_contacts(list_id:, description: nil, query: nil, json: nil, segment_id: nil, account_id: nil,
                        filter: nil, fiql: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "description": description,
            "query": query,
            "json": json,
            "segment_id": segment_id,
            "account_id": account_id,
            "filter": filter,
            "fiql": fiql
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/exports"
        end
        CakemailApiClient::CreateContactsExportResponse.from_json(json_object: response.body)
      end
    end

    # Show a Contacts Export.
    #
    # @param export_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_contacts_export(export_id: "export_id", list_id: 1)
    def get_contacts_export(export_id:, list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{export_id}/exports/#{list_id}"
        end
        CakemailApiClient::ContactsExportResponse.from_json(json_object: response.body)
      end
    end

    # Delete a Contacts Export.
    #
    # @param export_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ContactsExportDeleteResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_contacts_export(export_id: "export_id", list_id: 1)
    def delete_contacts_export(export_id:, list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{export_id}/exports/#{list_id}"
        end
        CakemailApiClient::ContactsExportDeleteResponse.from_json(json_object: response.body)
      end
    end

    # Download a Contacts Export.
    #
    # @param export_id [String]
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DownloadContactsExportResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.download_contacts_export(export_id: "export_id", list_id: 1)
    def download_contacts_export(export_id:, list_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{export_id}/exports/#{list_id}/download"
        end
        CakemailApiClient::DownloadContactsExportResponse.from_json(json_object: response.body)
      end
    end
  end
end
