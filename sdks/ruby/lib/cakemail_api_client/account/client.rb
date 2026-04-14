# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/account_response"
require_relative "../types/address"
require_relative "../types/account_owner"
require_relative "../types/domains"
require_relative "../types/patch_account_response"
require "async"

module CakemailApiClient
  class AccountClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::AccountClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Retrieve the full details of the authenticated user's account, including
    #  name, address, contact information, usage limits, feature flags, and domain
    #  configuration.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_self_account
    def get_self_account(request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/self"
      end
      CakemailApiClient::AccountResponse.from_json(json_object: response.body)
    end

    # Update the authenticated user's account. All fields are optional — only
    #  provided fields are updated. The address is validated against a geocoding
    #  service; if the provided address differs from the geocoded result, warnings
    #  with suggested corrections are included in the response.
    #
    # @param address [Hash] Mailing address of the accountRequest of type CakemailApiClient::Address, as a Hash
    #   * :address_1 (String)
    #   * :address_2 (String)
    #   * :city (String)
    #   * :country (String)
    #   * :province (String)
    #   * :postal_code (String)
    # @param name [String] Account display name
    # @param account_owner [Hash] User to set as account ownerRequest of type CakemailApiClient::AccountOwner, as a Hash
    #   * :user_id (Integer)
    # @param fax [String] Fax number
    # @param phone [String] Phone number
    # @param domains [Hash] Custom domain configurationRequest of type CakemailApiClient::Domains, as a Hash
    #   * :bounce (String)
    #   * :tracking (String)
    #   * :forward (String)
    # @param website [String] Account website URL
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_self_account
    def patch_self_account(address: nil, name: nil, account_owner: nil, fax: nil, phone: nil, domains: nil,
                           website: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          address: address,
          name: name,
          account_owner: account_owner,
          fax: fax,
          phone: phone,
          domains: domains,
          website: website
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/self"
      end
      CakemailApiClient::PatchAccountResponse.from_json(json_object: response.body)
    end

    # Convert the authenticated user's account into an organization. An
    #  organization account can create and manage sub-accounts, each with
    #  their own users, contacts, and campaigns. This operation is irreversible.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.convert_self_account_to_organization
    def convert_self_account_to_organization(request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/self/convert-to-organization"
      end
      CakemailApiClient::AccountResponse.from_json(json_object: response.body)
    end
  end

  class AsyncAccountClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncAccountClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Retrieve the full details of the authenticated user's account, including
    #  name, address, contact information, usage limits, feature flags, and domain
    #  configuration.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_self_account
    def get_self_account(request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/self"
        end
        CakemailApiClient::AccountResponse.from_json(json_object: response.body)
      end
    end

    # Update the authenticated user's account. All fields are optional — only
    #  provided fields are updated. The address is validated against a geocoding
    #  service; if the provided address differs from the geocoded result, warnings
    #  with suggested corrections are included in the response.
    #
    # @param address [Hash] Mailing address of the accountRequest of type CakemailApiClient::Address, as a Hash
    #   * :address_1 (String)
    #   * :address_2 (String)
    #   * :city (String)
    #   * :country (String)
    #   * :province (String)
    #   * :postal_code (String)
    # @param name [String] Account display name
    # @param account_owner [Hash] User to set as account ownerRequest of type CakemailApiClient::AccountOwner, as a Hash
    #   * :user_id (Integer)
    # @param fax [String] Fax number
    # @param phone [String] Phone number
    # @param domains [Hash] Custom domain configurationRequest of type CakemailApiClient::Domains, as a Hash
    #   * :bounce (String)
    #   * :tracking (String)
    #   * :forward (String)
    # @param website [String] Account website URL
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_self_account
    def patch_self_account(address: nil, name: nil, account_owner: nil, fax: nil, phone: nil, domains: nil,
                           website: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            address: address,
            name: name,
            account_owner: account_owner,
            fax: fax,
            phone: phone,
            domains: domains,
            website: website
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/self"
        end
        CakemailApiClient::PatchAccountResponse.from_json(json_object: response.body)
      end
    end

    # Convert the authenticated user's account into an organization. An
    #  organization account can create and manage sub-accounts, each with
    #  their own users, contacts, and campaigns. This operation is irreversible.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.convert_self_account_to_organization
    def convert_self_account_to_organization(request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/self/convert-to-organization"
        end
        CakemailApiClient::AccountResponse.from_json(json_object: response.body)
      end
    end
  end
end
