# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/senders_response"
require_relative "../types/languages"
require_relative "../types/create_sender_response"
require_relative "../types/sender_response"
require_relative "../types/delete_sender_response"
require_relative "../types/patch_sender_response"
require_relative "../types/confirm_sender_response"
require_relative "../types/resend_confirmation_email_response"
require "async"

module CakemailApiClient
  class SenderClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::SenderClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all sender identities configured for the account,
    #  including their confirmation status.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `email`
    #  - `confirmed`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendersResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_senders
    def list_senders(account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil, request_options: nil)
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
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders"
      end
      CakemailApiClient::SendersResponse.from_json(json_object: response.body)
    end

    # Add a new sender identity. A confirmation email is sent to the
    #  specified email address. The sender cannot be used until the
    #  email is confirmed.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Display name of the sender
    # @param email [String] Email address of the sender
    # @param language [CakemailApiClient::Languages] Language for sender-related communications
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_sender(name: "name", email: "email")
    def create_sender(name:, email:, account_id: nil, language: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          email: email,
          language: language
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders"
      end
      CakemailApiClient::CreateSenderResponse.from_json(json_object: response.body)
    end

    # Retrieve the details of a sender identity,
    #  including name, email, and confirmation status.
    #
    # @param sender_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_sender(sender_id: "sender_id")
    def get_sender(sender_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/#{sender_id}"
      end
      CakemailApiClient::SenderResponse.from_json(json_object: response.body)
    end

    # Delete a sender identity. Senders currently in use
    #  by active campaigns cannot be deleted.
    #
    # @param sender_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_sender(sender_id: "sender_id")
    def delete_sender(sender_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/#{sender_id}"
      end
      CakemailApiClient::DeleteSenderResponse.from_json(json_object: response.body)
    end

    # Update a sender's name. Changing the email address
    #  requires creating a new sender.
    #
    # @param sender_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Display name of the sender
    # @param language [CakemailApiClient::Languages] Language for sender-related communications
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchSenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_sender(sender_id: "sender_id")
    def patch_sender(sender_id:, account_id: nil, name: nil, language: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), name: name, language: language }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/#{sender_id}"
      end
      CakemailApiClient::PatchSenderResponse.from_json(json_object: response.body)
    end

    # Confirm a sender's email address using the token
    #  received in the confirmation email.
    #
    # @param confirmation_id [String] Confirmation token from the verification email
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ConfirmSenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.confirm_sender(confirmation_id: "confirmation_id")
    def confirm_sender(confirmation_id:, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), confirmation_id: confirmation_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/confirm-email"
      end
      CakemailApiClient::ConfirmSenderResponse.from_json(json_object: response.body)
    end

    # Resend the confirmation email for an unconfirmed sender.
    #
    # @param sender_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResendConfirmationEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.resend_confirmation_email(sender_id: "sender_id")
    def resend_confirmation_email(sender_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/#{sender_id}/resend-confirmation-email"
      end
      CakemailApiClient::ResendConfirmationEmailResponse.from_json(json_object: response.body)
    end
  end

  class AsyncSenderClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncSenderClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all sender identities configured for the account,
    #  including their confirmation status.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `email`
    #  - `confirmed`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendersResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_senders
    def list_senders(account_id: nil, page: nil, per_page: nil, with_count: nil, sort: nil, request_options: nil)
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
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders"
        end
        CakemailApiClient::SendersResponse.from_json(json_object: response.body)
      end
    end

    # Add a new sender identity. A confirmation email is sent to the
    #  specified email address. The sender cannot be used until the
    #  email is confirmed.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Display name of the sender
    # @param email [String] Email address of the sender
    # @param language [CakemailApiClient::Languages] Language for sender-related communications
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateSenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_sender(name: "name", email: "email")
    def create_sender(name:, email:, account_id: nil, language: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            email: email,
            language: language
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders"
        end
        CakemailApiClient::CreateSenderResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the details of a sender identity,
    #  including name, email, and confirmation status.
    #
    # @param sender_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_sender(sender_id: "sender_id")
    def get_sender(sender_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/#{sender_id}"
        end
        CakemailApiClient::SenderResponse.from_json(json_object: response.body)
      end
    end

    # Delete a sender identity. Senders currently in use
    #  by active campaigns cannot be deleted.
    #
    # @param sender_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteSenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_sender(sender_id: "sender_id")
    def delete_sender(sender_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/#{sender_id}"
        end
        CakemailApiClient::DeleteSenderResponse.from_json(json_object: response.body)
      end
    end

    # Update a sender's name. Changing the email address
    #  requires creating a new sender.
    #
    # @param sender_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Display name of the sender
    # @param language [CakemailApiClient::Languages] Language for sender-related communications
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchSenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_sender(sender_id: "sender_id")
    def patch_sender(sender_id:, account_id: nil, name: nil, language: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), name: name, language: language }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/#{sender_id}"
        end
        CakemailApiClient::PatchSenderResponse.from_json(json_object: response.body)
      end
    end

    # Confirm a sender's email address using the token
    #  received in the confirmation email.
    #
    # @param confirmation_id [String] Confirmation token from the verification email
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ConfirmSenderResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.confirm_sender(confirmation_id: "confirmation_id")
    def confirm_sender(confirmation_id:, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), confirmation_id: confirmation_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/confirm-email"
        end
        CakemailApiClient::ConfirmSenderResponse.from_json(json_object: response.body)
      end
    end

    # Resend the confirmation email for an unconfirmed sender.
    #
    # @param sender_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResendConfirmationEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.resend_confirmation_email(sender_id: "sender_id")
    def resend_confirmation_email(sender_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/brands/default/senders/#{sender_id}/resend-confirmation-email"
        end
        CakemailApiClient::ResendConfirmationEmailResponse.from_json(json_object: response.body)
      end
    end
  end
end
