# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/interests_response"
require_relative "../types/interest_created_response"
require_relative "../types/interest_response"
require_relative "../types/interest_deleted_response"
require_relative "../types/interest_patched_response"
require "async"

module CakemailApiClient
  class InterestClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::InterestClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all interests defined for the account.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_interests(list_id: 1)
    def list_interests(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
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
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests"
      end
      CakemailApiClient::InterestsResponse.from_json(json_object: response.body)
    end

    # Create a new interest category.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param alias_ [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestCreatedResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_interest(list_id: 1, name: "name")
    def create_interest(list_id:, name:, account_id: nil, alias_: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), name: name, alias: alias_ }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests"
      end
      CakemailApiClient::InterestCreatedResponse.from_json(json_object: response.body)
    end

    # Retrieve the details of an interest.
    #
    # @param list_id [Integer]
    # @param interest_name [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_interest(list_id: 1, interest_name: "interest_name")
    def get_interest(list_id:, interest_name:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests/#{interest_name}"
      end
      CakemailApiClient::InterestResponse.from_json(json_object: response.body)
    end

    # Delete an interest. Contacts that had this interest will have it removed.
    #
    # @param list_id [Integer]
    # @param interest_name [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestDeletedResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_interest(list_id: 1, interest_name: "interest_name")
    def delete_interest(list_id:, interest_name:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests/#{interest_name}"
      end
      CakemailApiClient::InterestDeletedResponse.from_json(json_object: response.body)
    end

    # Update an interest's name.
    #
    # @param list_id [Integer]
    # @param interest_name [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param alias_ [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestPatchedResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_interest(list_id: 1, interest_name: "interest_name")
    def patch_interest(list_id:, interest_name:, account_id: nil, name: nil, alias_: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), name: name, alias: alias_ }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests/#{interest_name}"
      end
      CakemailApiClient::InterestPatchedResponse.from_json(json_object: response.body)
    end
  end

  class AsyncInterestClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncInterestClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all interests defined for the account.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_interests(list_id: 1)
    def list_interests(list_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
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
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests"
        end
        CakemailApiClient::InterestsResponse.from_json(json_object: response.body)
      end
    end

    # Create a new interest category.
    #
    # @param list_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param alias_ [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestCreatedResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_interest(list_id: 1, name: "name")
    def create_interest(list_id:, name:, account_id: nil, alias_: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), name: name, alias: alias_ }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests"
        end
        CakemailApiClient::InterestCreatedResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the details of an interest.
    #
    # @param list_id [Integer]
    # @param interest_name [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_interest(list_id: 1, interest_name: "interest_name")
    def get_interest(list_id:, interest_name:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests/#{interest_name}"
        end
        CakemailApiClient::InterestResponse.from_json(json_object: response.body)
      end
    end

    # Delete an interest. Contacts that had this interest will have it removed.
    #
    # @param list_id [Integer]
    # @param interest_name [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestDeletedResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_interest(list_id: 1, interest_name: "interest_name")
    def delete_interest(list_id:, interest_name:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests/#{interest_name}"
        end
        CakemailApiClient::InterestDeletedResponse.from_json(json_object: response.body)
      end
    end

    # Update an interest's name.
    #
    # @param list_id [Integer]
    # @param interest_name [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String]
    # @param alias_ [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::InterestPatchedResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_interest(list_id: 1, interest_name: "interest_name")
    def patch_interest(list_id:, interest_name:, account_id: nil, name: nil, alias_: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), name: name, alias: alias_ }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/lists/#{list_id}/interests/#{interest_name}"
        end
        CakemailApiClient::InterestPatchedResponse.from_json(json_object: response.body)
      end
    end
  end
end
