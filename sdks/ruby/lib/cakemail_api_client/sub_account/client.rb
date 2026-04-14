# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/accounts_response"
require_relative "../types/address"
require_relative "../types/account_owner_user"
require_relative "../types/usage_limits"
require_relative "../types/domains"
require_relative "../types/create_account_response"
require_relative "../types/account_response"
require_relative "../types/delete_account_response"
require_relative "../types/account_owner"
require_relative "../types/patch_account_response"
require_relative "../types/suspend_account_response"
require_relative "../types/unsuspend_account_response"
require_relative "../types/confirm_account_response"
require_relative "../types/resend_account_verification_email_response"
require "async"

module CakemailApiClient
  class SubAccountClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::SubAccountClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all sub-accounts under the authenticated partner or organization account.
    #
    # @param partner_account_id [Integer]
    # @param recursive [Boolean]
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `created_on`
    # @param filter [String] Valid Terms:
    #  - `name`
    #  - `status`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_accounts
    def list_accounts(partner_account_id: nil, recursive: nil, page: nil, per_page: nil, with_count: nil, sort: nil,
                      filter: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "partner_account_id": partner_account_id,
          "recursive": recursive,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "sort": sort,
          "filter": filter
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts"
      end
      CakemailApiClient::AccountsResponse.from_json(json_object: response.body)
    end

    # Create a new sub-account under the authenticated partner or organization
    #  account.
    #
    # @param partner_account_id [Integer]
    # @param skip_verification [Boolean]
    # @param name [String] Account display name
    # @param address [Hash] Mailing address of the accountRequest of type CakemailApiClient::Address, as a Hash
    #   * :address_1 (String)
    #   * :address_2 (String)
    #   * :city (String)
    #   * :country (String)
    #   * :province (String)
    #   * :postal_code (String)
    # @param account_owner [Hash] User to set as account ownerRequest of type CakemailApiClient::AccountOwnerUser, as a Hash
    #   * :first_name (String)
    #   * :last_name (String)
    #   * :title (String)
    #   * :office_phone (String)
    #   * :mobile_phone (String)
    #   * :language (CakemailApiClient::Languages)
    #   * :timezone (String)
    #   * :password (String)
    #   * :email (String)
    #   * :password_strength_requirement (CakemailApiClient::PasswordStrengthRequirement)
    # @param fax [String] Fax number
    # @param phone [String] Phone number
    # @param website [String] Account website URL
    # @param usage_limits [Hash] Account usage limits and feature flagsRequest of type CakemailApiClient::UsageLimits, as a Hash
    #   * :starts_on (Integer)
    #   * :per_campaign (Integer)
    #   * :per_month (Integer)
    #   * :maximum_contacts (Integer)
    #   * :lists (Integer)
    #   * :users (Integer)
    #   * :campaign_blueprints (Integer)
    #   * :automation_conditions (Integer)
    #   * :use_campaign_blueprints (Boolean)
    #   * :use_automation_conditions (Boolean)
    #   * :use_automations (Boolean)
    #   * :use_automation_customwebhooks (Boolean)
    #   * :use_html_editor (Boolean)
    #   * :use_contact_export (Boolean)
    #   * :use_custom_merge_tags (Boolean)
    #   * :use_list_redirection (Boolean)
    #   * :use_behavioral_segmentation (Boolean)
    #   * :use_ab_split (Boolean)
    #   * :use_smart_email_resource (Boolean)
    #   * :use_smart_blueprint (Boolean)
    #   * :use_brand (Boolean)
    #   * :use_email_api (Boolean)
    #   * :insert_reseller_logo (Boolean)
    #   * :use_tags_in_automation (Boolean)
    #   * :use_tags (Boolean)
    #   * :use_forms (Boolean)
    #   * :use_popups (Boolean)
    #   * :use_pages (Boolean)
    #   * :use_pages_redirection (Boolean)
    #   * :use_ai_generation (Boolean)
    # @param domains [Hash] Custom domain configurationRequest of type CakemailApiClient::Domains, as a Hash
    #   * :bounce (String)
    #   * :tracking (String)
    #   * :forward (String)
    # @param trial [Boolean] Whether this is a trial account
    # @param partner [Boolean] Whether this is a partner account
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_account(name: "name")
    def create_account(name:, partner_account_id: nil, skip_verification: nil, address: nil, account_owner: nil,
                       fax: nil, phone: nil, website: nil, usage_limits: nil, domains: nil, trial: nil, partner: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "partner_account_id": partner_account_id,
          "skip_verification": skip_verification
        }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          address: address,
          account_owner: account_owner,
          fax: fax,
          phone: phone,
          website: website,
          usage_limits: usage_limits,
          domains: domains,
          trial: trial,
          partner: partner
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts"
      end
      CakemailApiClient::CreateAccountResponse.from_json(json_object: response.body)
    end

    # Retrieve the full details of a sub-account.
    #
    # @param account_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_account(account_id: "account_id")
    def get_account(account_id:, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}"
      end
      CakemailApiClient::AccountResponse.from_json(json_object: response.body)
    end

    # Delete a sub-account. This action is permanent.
    #
    # @param account_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_account(account_id: "account_id")
    def delete_account(account_id:, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}"
      end
      CakemailApiClient::DeleteAccountResponse.from_json(json_object: response.body)
    end

    # Update a sub-account's settings, including name, address, usage limits, and
    #  feature flags.
    #
    # @param account_id [Integer]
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
    # @param usage_limits [Hash] Account usage limits and feature flagsRequest of type CakemailApiClient::UsageLimits, as a Hash
    #   * :starts_on (Integer)
    #   * :per_campaign (Integer)
    #   * :per_month (Integer)
    #   * :maximum_contacts (Integer)
    #   * :lists (Integer)
    #   * :users (Integer)
    #   * :campaign_blueprints (Integer)
    #   * :automation_conditions (Integer)
    #   * :use_campaign_blueprints (Boolean)
    #   * :use_automation_conditions (Boolean)
    #   * :use_automations (Boolean)
    #   * :use_automation_customwebhooks (Boolean)
    #   * :use_html_editor (Boolean)
    #   * :use_contact_export (Boolean)
    #   * :use_custom_merge_tags (Boolean)
    #   * :use_list_redirection (Boolean)
    #   * :use_behavioral_segmentation (Boolean)
    #   * :use_ab_split (Boolean)
    #   * :use_smart_email_resource (Boolean)
    #   * :use_smart_blueprint (Boolean)
    #   * :use_brand (Boolean)
    #   * :use_email_api (Boolean)
    #   * :insert_reseller_logo (Boolean)
    #   * :use_tags_in_automation (Boolean)
    #   * :use_tags (Boolean)
    #   * :use_forms (Boolean)
    #   * :use_popups (Boolean)
    #   * :use_pages (Boolean)
    #   * :use_pages_redirection (Boolean)
    #   * :use_ai_generation (Boolean)
    # @param trial [Boolean] Whether this is a trial account
    # @param partner [Boolean] Whether this is a partner account
    # @param metadata [Hash{String => Object}] Arbitrary metadata for the account
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_account(account_id: 1)
    def patch_account(account_id:, address: nil, name: nil, account_owner: nil, fax: nil, phone: nil, domains: nil,
                      website: nil, usage_limits: nil, trial: nil, partner: nil, metadata: nil, request_options: nil)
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
          website: website,
          usage_limits: usage_limits,
          trial: trial,
          partner: partner,
          metadata: metadata
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}"
      end
      CakemailApiClient::PatchAccountResponse.from_json(json_object: response.body)
    end

    # Suspend a sub-account, preventing its users from logging in or sending emails.
    #
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuspendAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.suspend_account(account_id: 1)
    def suspend_account(account_id:, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}/suspend"
      end
      CakemailApiClient::SuspendAccountResponse.from_json(json_object: response.body)
    end

    # Restore a suspended sub-account, allowing its users to log in and send emails
    #  again.
    #
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnsuspendAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unsuspend_account(account_id: 1)
    def unsuspend_account(account_id:, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}/unsuspend"
      end
      CakemailApiClient::UnsuspendAccountResponse.from_json(json_object: response.body)
    end

    # Confirm a pending sub-account using the confirmation token from the verification
    #  email.
    #
    # @param account_id [String]
    # @param confirmation [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ConfirmAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.confirm_account(account_id: "account_id", confirmation: "confirmation")
    def confirm_account(account_id:, confirmation:, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), confirmation: confirmation }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}/confirm"
      end
      CakemailApiClient::ConfirmAccountResponse.from_json(json_object: response.body)
    end

    # Resend the verification email for a pending sub-account.
    #
    # @param email [String] Email address to resend the verification to
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResendAccountVerificationEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.resend_account_verification(email: "email")
    def resend_account_verification(email:, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), email: email }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/resend-verification-email"
      end
      CakemailApiClient::ResendAccountVerificationEmailResponse.from_json(json_object: response.body)
    end

    # Convert a sub-account into an organization, allowing it to manage its own
    #  sub-accounts.
    #
    # @param account_id [Integer]
    # @param migrate_owner [Boolean] Migrate the account owner from the original account to the Organization.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.convert_account_to_organization(account_id: 1)
    def convert_account_to_organization(account_id:, migrate_owner: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), migrate_owner: migrate_owner }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}/convert-to-organization"
      end
      CakemailApiClient::AccountResponse.from_json(json_object: response.body)
    end
  end

  class AsyncSubAccountClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncSubAccountClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all sub-accounts under the authenticated partner or organization account.
    #
    # @param partner_account_id [Integer]
    # @param recursive [Boolean]
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `created_on`
    # @param filter [String] Valid Terms:
    #  - `name`
    #  - `status`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_accounts
    def list_accounts(partner_account_id: nil, recursive: nil, page: nil, per_page: nil, with_count: nil, sort: nil,
                      filter: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "partner_account_id": partner_account_id,
            "recursive": recursive,
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "sort": sort,
            "filter": filter
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts"
        end
        CakemailApiClient::AccountsResponse.from_json(json_object: response.body)
      end
    end

    # Create a new sub-account under the authenticated partner or organization
    #  account.
    #
    # @param partner_account_id [Integer]
    # @param skip_verification [Boolean]
    # @param name [String] Account display name
    # @param address [Hash] Mailing address of the accountRequest of type CakemailApiClient::Address, as a Hash
    #   * :address_1 (String)
    #   * :address_2 (String)
    #   * :city (String)
    #   * :country (String)
    #   * :province (String)
    #   * :postal_code (String)
    # @param account_owner [Hash] User to set as account ownerRequest of type CakemailApiClient::AccountOwnerUser, as a Hash
    #   * :first_name (String)
    #   * :last_name (String)
    #   * :title (String)
    #   * :office_phone (String)
    #   * :mobile_phone (String)
    #   * :language (CakemailApiClient::Languages)
    #   * :timezone (String)
    #   * :password (String)
    #   * :email (String)
    #   * :password_strength_requirement (CakemailApiClient::PasswordStrengthRequirement)
    # @param fax [String] Fax number
    # @param phone [String] Phone number
    # @param website [String] Account website URL
    # @param usage_limits [Hash] Account usage limits and feature flagsRequest of type CakemailApiClient::UsageLimits, as a Hash
    #   * :starts_on (Integer)
    #   * :per_campaign (Integer)
    #   * :per_month (Integer)
    #   * :maximum_contacts (Integer)
    #   * :lists (Integer)
    #   * :users (Integer)
    #   * :campaign_blueprints (Integer)
    #   * :automation_conditions (Integer)
    #   * :use_campaign_blueprints (Boolean)
    #   * :use_automation_conditions (Boolean)
    #   * :use_automations (Boolean)
    #   * :use_automation_customwebhooks (Boolean)
    #   * :use_html_editor (Boolean)
    #   * :use_contact_export (Boolean)
    #   * :use_custom_merge_tags (Boolean)
    #   * :use_list_redirection (Boolean)
    #   * :use_behavioral_segmentation (Boolean)
    #   * :use_ab_split (Boolean)
    #   * :use_smart_email_resource (Boolean)
    #   * :use_smart_blueprint (Boolean)
    #   * :use_brand (Boolean)
    #   * :use_email_api (Boolean)
    #   * :insert_reseller_logo (Boolean)
    #   * :use_tags_in_automation (Boolean)
    #   * :use_tags (Boolean)
    #   * :use_forms (Boolean)
    #   * :use_popups (Boolean)
    #   * :use_pages (Boolean)
    #   * :use_pages_redirection (Boolean)
    #   * :use_ai_generation (Boolean)
    # @param domains [Hash] Custom domain configurationRequest of type CakemailApiClient::Domains, as a Hash
    #   * :bounce (String)
    #   * :tracking (String)
    #   * :forward (String)
    # @param trial [Boolean] Whether this is a trial account
    # @param partner [Boolean] Whether this is a partner account
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_account(name: "name")
    def create_account(name:, partner_account_id: nil, skip_verification: nil, address: nil, account_owner: nil,
                       fax: nil, phone: nil, website: nil, usage_limits: nil, domains: nil, trial: nil, partner: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "partner_account_id": partner_account_id,
            "skip_verification": skip_verification
          }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            address: address,
            account_owner: account_owner,
            fax: fax,
            phone: phone,
            website: website,
            usage_limits: usage_limits,
            domains: domains,
            trial: trial,
            partner: partner
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts"
        end
        CakemailApiClient::CreateAccountResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the full details of a sub-account.
    #
    # @param account_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_account(account_id: "account_id")
    def get_account(account_id:, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}"
        end
        CakemailApiClient::AccountResponse.from_json(json_object: response.body)
      end
    end

    # Delete a sub-account. This action is permanent.
    #
    # @param account_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_account(account_id: "account_id")
    def delete_account(account_id:, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}"
        end
        CakemailApiClient::DeleteAccountResponse.from_json(json_object: response.body)
      end
    end

    # Update a sub-account's settings, including name, address, usage limits, and
    #  feature flags.
    #
    # @param account_id [Integer]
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
    # @param usage_limits [Hash] Account usage limits and feature flagsRequest of type CakemailApiClient::UsageLimits, as a Hash
    #   * :starts_on (Integer)
    #   * :per_campaign (Integer)
    #   * :per_month (Integer)
    #   * :maximum_contacts (Integer)
    #   * :lists (Integer)
    #   * :users (Integer)
    #   * :campaign_blueprints (Integer)
    #   * :automation_conditions (Integer)
    #   * :use_campaign_blueprints (Boolean)
    #   * :use_automation_conditions (Boolean)
    #   * :use_automations (Boolean)
    #   * :use_automation_customwebhooks (Boolean)
    #   * :use_html_editor (Boolean)
    #   * :use_contact_export (Boolean)
    #   * :use_custom_merge_tags (Boolean)
    #   * :use_list_redirection (Boolean)
    #   * :use_behavioral_segmentation (Boolean)
    #   * :use_ab_split (Boolean)
    #   * :use_smart_email_resource (Boolean)
    #   * :use_smart_blueprint (Boolean)
    #   * :use_brand (Boolean)
    #   * :use_email_api (Boolean)
    #   * :insert_reseller_logo (Boolean)
    #   * :use_tags_in_automation (Boolean)
    #   * :use_tags (Boolean)
    #   * :use_forms (Boolean)
    #   * :use_popups (Boolean)
    #   * :use_pages (Boolean)
    #   * :use_pages_redirection (Boolean)
    #   * :use_ai_generation (Boolean)
    # @param trial [Boolean] Whether this is a trial account
    # @param partner [Boolean] Whether this is a partner account
    # @param metadata [Hash{String => Object}] Arbitrary metadata for the account
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_account(account_id: 1)
    def patch_account(account_id:, address: nil, name: nil, account_owner: nil, fax: nil, phone: nil, domains: nil,
                      website: nil, usage_limits: nil, trial: nil, partner: nil, metadata: nil, request_options: nil)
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
            website: website,
            usage_limits: usage_limits,
            trial: trial,
            partner: partner,
            metadata: metadata
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}"
        end
        CakemailApiClient::PatchAccountResponse.from_json(json_object: response.body)
      end
    end

    # Suspend a sub-account, preventing its users from logging in or sending emails.
    #
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuspendAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.suspend_account(account_id: 1)
    def suspend_account(account_id:, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}/suspend"
        end
        CakemailApiClient::SuspendAccountResponse.from_json(json_object: response.body)
      end
    end

    # Restore a suspended sub-account, allowing its users to log in and send emails
    #  again.
    #
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UnsuspendAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unsuspend_account(account_id: 1)
    def unsuspend_account(account_id:, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}/unsuspend"
        end
        CakemailApiClient::UnsuspendAccountResponse.from_json(json_object: response.body)
      end
    end

    # Confirm a pending sub-account using the confirmation token from the verification
    #  email.
    #
    # @param account_id [String]
    # @param confirmation [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ConfirmAccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.confirm_account(account_id: "account_id", confirmation: "confirmation")
    def confirm_account(account_id:, confirmation:, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), confirmation: confirmation }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}/confirm"
        end
        CakemailApiClient::ConfirmAccountResponse.from_json(json_object: response.body)
      end
    end

    # Resend the verification email for a pending sub-account.
    #
    # @param email [String] Email address to resend the verification to
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResendAccountVerificationEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.resend_account_verification(email: "email")
    def resend_account_verification(email:, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), email: email }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/resend-verification-email"
        end
        CakemailApiClient::ResendAccountVerificationEmailResponse.from_json(json_object: response.body)
      end
    end

    # Convert a sub-account into an organization, allowing it to manage its own
    #  sub-accounts.
    #
    # @param account_id [Integer]
    # @param migrate_owner [Boolean] Migrate the account owner from the original account to the Organization.
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::AccountResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.convert_account_to_organization(account_id: 1)
    def convert_account_to_organization(account_id:, migrate_owner: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), migrate_owner: migrate_owner }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/accounts/#{account_id}/convert-to-organization"
        end
        CakemailApiClient::AccountResponse.from_json(json_object: response.body)
      end
    end
  end
end
