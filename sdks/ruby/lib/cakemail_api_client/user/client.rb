# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/user_response"
require_relative "../types/languages"
require_relative "../types/reset_password_response"
require_relative "../types/reset_password_confirm_response"
require_relative "../types/users_response"
require_relative "../types/password_strength_requirement"
require_relative "../types/create_user_response"
require_relative "../types/delete_user_response"
require_relative "../types/change_password"
require_relative "../types/patch_user_response"
require_relative "../types/suspend_user_response"
require_relative "../types/confirm_user_response"
require_relative "../types/resend_user_verification_email_response"
require_relative "../types/list_mfa_response"
require_relative "../types/mfa_type"
require_relative "../types/create_mfa_response"
require_relative "../types/activate_mfa_response"
require_relative "../types/recovery_codes_response"
require_relative "../types/get_mfa_portal_response"
require_relative "../types/delete_mfa_response"
require "async"

module CakemailApiClient
  class UserClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::UserClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Retrieve the profile of the currently authenticated user, including
    #  name, email, language, timezone, and activity timestamps.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_self_user
    def get_self_user(request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/self"
      end
      CakemailApiClient::UserResponse.from_json(json_object: response.body)
    end

    # Sends an email containing a reset password token.
    #
    # @param account_id [Integer]
    # @param language [CakemailApiClient::Languages]
    # @param email [String] Email address of the user requesting a password reset
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResetPasswordResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.forgot_my_password(email: "email")
    def forgot_my_password(email:, account_id: nil, language: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "language": language
        }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), email: email }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/forgot-my-password"
      end
      CakemailApiClient::ResetPasswordResponse.from_json(json_object: response.body)
    end

    # Sends an email containing a reset password token.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResetPasswordResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.reset_self_password
    def reset_self_password(request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/self/reset-password"
      end
      CakemailApiClient::ResetPasswordResponse.from_json(json_object: response.body)
    end

    # Sends an email containing a reset password token.
    #
    # @param user_id [Integer]
    # @param account_id [Integer]
    # @param invalidate_current_password [Boolean] If true, immediately invalidates the current password, forcing the user to reset
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResetPasswordResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.reset_user_password(user_id: 1)
    def reset_user_password(user_id:, account_id: nil, invalidate_current_password: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          invalidate_current_password: invalidate_current_password
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/reset-password"
      end
      CakemailApiClient::ResetPasswordResponse.from_json(json_object: response.body)
    end

    # Change a user password if the reset password token is valid for that user.
    #
    # @param token [String] Password reset token received via email
    # @param password [String] New password to set
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResetPasswordConfirmResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.reset_password_confirm(token: "token", password: "password")
    def reset_password_confirm(token:, password:, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), token: token, password: password }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/reset-password-confirm"
      end
      CakemailApiClient::ResetPasswordConfirmResponse.from_json(json_object: response.body)
    end

    # List all users in the authenticated user's account. Results can be
    #  filtered by status (active, suspended, or pending) and by email address.
    #  Pending users are those who have been invited but have not yet confirmed
    #  their account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `email`
    #  - `status`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UsersResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_users
    def list_users(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, request_options: nil)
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
        req.url "#{@request_client.get_url(request_options: request_options)}/users"
      end
      CakemailApiClient::UsersResponse.from_json(json_object: response.body)
    end

    # Create a new user in the account. By default, the user is created in a
    #  pending state and a verification email is sent. The user must confirm
    #  their account by following the link in the email and setting a password.
    #  Accounts with the appropriate permissions can skip email verification
    #  and create confirmed users directly by providing a password in the request.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param skip_verification [Boolean]
    # @param first_name [String] First name
    # @param last_name [String] Last name
    # @param title [String] Job title
    # @param office_phone [String] Office phone number
    # @param mobile_phone [String] Mobile phone number (digits only)
    # @param language [CakemailApiClient::Languages] Preferred language (e.g. en_US, fr_FR)
    # @param timezone [String] IANA timezone identifier (e.g. America/Montreal)
    # @param password [String] Password (only when creating confirmed users with skip_verification permission)
    # @param email [String] Email address, used as the login username
    # @param password_strength_requirement [CakemailApiClient::PasswordStrengthRequirement] Minimum entropy requirement for the password
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_user(
    #    first_name: "first_name",
    #    last_name: "last_name",
    #    email: "email"
    #  )
    def create_user(first_name:, last_name:, email:, account_id: nil, skip_verification: nil, title: nil, office_phone: nil,
                    mobile_phone: nil, language: nil, timezone: nil, password: nil, password_strength_requirement: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "skip_verification": skip_verification
        }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          first_name: first_name,
          last_name: last_name,
          title: title,
          office_phone: office_phone,
          mobile_phone: mobile_phone,
          language: language,
          timezone: timezone,
          password: password,
          email: email,
          password_strength_requirement: password_strength_requirement
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users"
      end
      CakemailApiClient::CreateUserResponse.from_json(json_object: response.body)
    end

    # Retrieve a user's details by ID. Accepts both confirmed user IDs (numeric)
    #  and pending user IDs (alphanumeric). Pending users are those who have been
    #  invited but have not yet completed email verification.
    #
    # @param user_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_user(user_id: "user_id")
    def get_user(user_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}"
      end
      CakemailApiClient::UserResponse.from_json(json_object: response.body)
    end

    # Delete a user from the account. Works for both confirmed users (numeric ID)
    #  and pending users (alphanumeric ID) who have not yet completed verification.
    #
    # @param user_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_user(user_id: "user_id")
    def delete_user(user_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}"
      end
      CakemailApiClient::DeleteUserResponse.from_json(json_object: response.body)
    end

    # Update a user's profile. All fields are optional — only provided fields
    #  are updated. To change a password, the user's current password must be
    #  verified unless the caller has admin-level override permissions.
    #
    # @param user_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param first_name [String]
    # @param last_name [String]
    # @param title [String] Job title
    # @param office_phone [String] Office phone number
    # @param mobile_phone [String] Mobile phone number (digits only)
    # @param language [CakemailApiClient::Languages] Preferred language (e.g. en_US, fr_FR)
    # @param timezone [String] IANA timezone identifier (e.g. America/Montreal)
    # @param password [Hash] Request of type CakemailApiClient::ChangePassword, as a Hash
    #   * :current (String)
    #   * :new (String)
    #   * :password_strength_requirement (CakemailApiClient::PasswordStrengthRequirement)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_user(user_id: "user_id")
    def patch_user(user_id:, account_id: nil, first_name: nil, last_name: nil, title: nil, office_phone: nil,
                   mobile_phone: nil, language: nil, timezone: nil, password: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          first_name: first_name,
          last_name: last_name,
          title: title,
          office_phone: office_phone,
          mobile_phone: mobile_phone,
          language: language,
          timezone: timezone,
          password: password
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}"
      end
      CakemailApiClient::PatchUserResponse.from_json(json_object: response.body)
    end

    # Suspend a user, preventing them from logging in or performing any actions.
    #  The user's data is preserved and can be restored by unsuspending.
    #
    # @param user_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuspendUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.suspend_user(user_id: 1)
    def suspend_user(user_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/suspend"
      end
      CakemailApiClient::SuspendUserResponse.from_json(json_object: response.body)
    end

    # Restore a previously suspended user, allowing them to log in and
    #  perform actions again.
    #
    # @param user_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuspendUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unsuspend_user(user_id: 1)
    def unsuspend_user(user_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/unsuspend"
      end
      CakemailApiClient::SuspendUserResponse.from_json(json_object: response.body)
    end

    # Confirm a pending user using the confirmation hash from the verification
    #  email. The user must set a password that meets the account's strength
    #  requirements. Once confirmed, the user can log in and access the platform.
    #
    # @param user_id [String]
    # @param confirmation [String] Confirmation hash from the verification email
    # @param password [String] Password to set for the new account (minimum 8 characters)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ConfirmUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.confirm_user(
    #    user_id: "user_id",
    #    confirmation: "confirmation",
    #    password: "password"
    #  )
    def confirm_user(user_id:, confirmation:, password:, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          confirmation: confirmation,
          password: password
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/confirm"
      end
      CakemailApiClient::ConfirmUserResponse.from_json(json_object: response.body)
    end

    # Resend the verification email to a pending user who has not yet confirmed
    #  their account. Rate-limited to prevent abuse.
    #
    # @param user_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResendUserVerificationEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.resend_user_verification(user_id: "user_id")
    def resend_user_verification(user_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/resend-verification-email"
      end
      CakemailApiClient::ResendUserVerificationEmailResponse.from_json(json_object: response.body)
    end

    # List all multi-factor authentication methods configured for the
    #  authenticated user, including their type and activation status.
    #
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListMfaResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_mfa
    def list_mfa(page: nil, per_page: nil, with_count: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "page": page,
          "per_page": per_page,
          "with_count": with_count
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa"
      end
      CakemailApiClient::ListMfaResponse.from_json(json_object: response.body)
    end

    # Register a new MFA method for the authenticated user. Currently supports
    #  TOTP (time-based one-time password) via authenticator apps. Returns a
    #  QR code and secret key for setup. The method must be activated with a
    #  valid code before it takes effect.
    #
    # @param type [CakemailApiClient::MFA_TYPE]
    # @param description [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateMfaResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_mfa(type: "totp")
    def create_mfa(type:, description: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          type: type,
          description: description
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa"
      end
      CakemailApiClient::CreateMfaResponse.from_json(json_object: response.body)
    end

    # Activate a previously registered MFA method by verifying a code generated
    #  by the authenticator app. Once activated, the user will be required to
    #  complete an MFA challenge on every login.
    #
    # @param mfa_id [String]
    # @param code [String] 6 digit code from this MFA method
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActivateMfaResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.activate_mfa(mfa_id: "mfa_id", code: "code")
    def activate_mfa(mfa_id:, code:, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), code: code }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa/#{mfa_id}/activate"
      end
      CakemailApiClient::ActivateMfaResponse.from_json(json_object: response.body)
    end

    # Retrieve the MFA recovery codes for the authenticated user. Recovery codes
    #  are single-use codes that can be used to log in if the user loses access
    #  to their authenticator app. Each code is a 12-character hexadecimal string.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::RecoveryCodesResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_mfa_recovery_codes
    def get_mfa_recovery_codes(request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa-recovery-codes"
      end
      CakemailApiClient::RecoveryCodesResponse.from_json(json_object: response.body)
    end

    # Get a URL to the MFA management portal where the user can manage their
    #  authentication methods. Optionally provide a `return_url` to redirect
    #  the user back after they complete their changes.
    #
    # @param return_url [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetMfaPortalResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_mfa_portal
    def get_mfa_portal(return_url: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "return_url": return_url }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa-portal"
      end
      CakemailApiClient::GetMfaPortalResponse.from_json(json_object: response.body)
    end

    # Remove an MFA method from the authenticated user's account. If this is
    #  the user's only active MFA method, MFA will be disabled for their account.
    #
    # @param mfa_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteMfaResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_mfa(mfa_id: "mfa_id")
    def delete_mfa(mfa_id:, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa/#{mfa_id}"
      end
      CakemailApiClient::DeleteMfaResponse.from_json(json_object: response.body)
    end
  end

  class AsyncUserClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncUserClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # Retrieve the profile of the currently authenticated user, including
    #  name, email, language, timezone, and activity timestamps.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_self_user
    def get_self_user(request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/self"
        end
        CakemailApiClient::UserResponse.from_json(json_object: response.body)
      end
    end

    # Sends an email containing a reset password token.
    #
    # @param account_id [Integer]
    # @param language [CakemailApiClient::Languages]
    # @param email [String] Email address of the user requesting a password reset
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResetPasswordResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.forgot_my_password(email: "email")
    def forgot_my_password(email:, account_id: nil, language: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "language": language
          }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), email: email }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/forgot-my-password"
        end
        CakemailApiClient::ResetPasswordResponse.from_json(json_object: response.body)
      end
    end

    # Sends an email containing a reset password token.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResetPasswordResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.reset_self_password
    def reset_self_password(request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/self/reset-password"
        end
        CakemailApiClient::ResetPasswordResponse.from_json(json_object: response.body)
      end
    end

    # Sends an email containing a reset password token.
    #
    # @param user_id [Integer]
    # @param account_id [Integer]
    # @param invalidate_current_password [Boolean] If true, immediately invalidates the current password, forcing the user to reset
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResetPasswordResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.reset_user_password(user_id: 1)
    def reset_user_password(user_id:, account_id: nil, invalidate_current_password: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            invalidate_current_password: invalidate_current_password
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/reset-password"
        end
        CakemailApiClient::ResetPasswordResponse.from_json(json_object: response.body)
      end
    end

    # Change a user password if the reset password token is valid for that user.
    #
    # @param token [String] Password reset token received via email
    # @param password [String] New password to set
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResetPasswordConfirmResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.reset_password_confirm(token: "token", password: "password")
    def reset_password_confirm(token:, password:, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), token: token, password: password }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/reset-password-confirm"
        end
        CakemailApiClient::ResetPasswordConfirmResponse.from_json(json_object: response.body)
      end
    end

    # List all users in the authenticated user's account. Results can be
    #  filtered by status (active, suspended, or pending) and by email address.
    #  Pending users are those who have been invited but have not yet confirmed
    #  their account.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `email`
    #  - `status`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UsersResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_users
    def list_users(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, request_options: nil)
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
          req.url "#{@request_client.get_url(request_options: request_options)}/users"
        end
        CakemailApiClient::UsersResponse.from_json(json_object: response.body)
      end
    end

    # Create a new user in the account. By default, the user is created in a
    #  pending state and a verification email is sent. The user must confirm
    #  their account by following the link in the email and setting a password.
    #  Accounts with the appropriate permissions can skip email verification
    #  and create confirmed users directly by providing a password in the request.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param skip_verification [Boolean]
    # @param first_name [String] First name
    # @param last_name [String] Last name
    # @param title [String] Job title
    # @param office_phone [String] Office phone number
    # @param mobile_phone [String] Mobile phone number (digits only)
    # @param language [CakemailApiClient::Languages] Preferred language (e.g. en_US, fr_FR)
    # @param timezone [String] IANA timezone identifier (e.g. America/Montreal)
    # @param password [String] Password (only when creating confirmed users with skip_verification permission)
    # @param email [String] Email address, used as the login username
    # @param password_strength_requirement [CakemailApiClient::PasswordStrengthRequirement] Minimum entropy requirement for the password
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_user(
    #    first_name: "first_name",
    #    last_name: "last_name",
    #    email: "email"
    #  )
    def create_user(first_name:, last_name:, email:, account_id: nil, skip_verification: nil, title: nil, office_phone: nil,
                    mobile_phone: nil, language: nil, timezone: nil, password: nil, password_strength_requirement: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "skip_verification": skip_verification
          }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            first_name: first_name,
            last_name: last_name,
            title: title,
            office_phone: office_phone,
            mobile_phone: mobile_phone,
            language: language,
            timezone: timezone,
            password: password,
            email: email,
            password_strength_requirement: password_strength_requirement
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users"
        end
        CakemailApiClient::CreateUserResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve a user's details by ID. Accepts both confirmed user IDs (numeric)
    #  and pending user IDs (alphanumeric). Pending users are those who have been
    #  invited but have not yet completed email verification.
    #
    # @param user_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::UserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_user(user_id: "user_id")
    def get_user(user_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}"
        end
        CakemailApiClient::UserResponse.from_json(json_object: response.body)
      end
    end

    # Delete a user from the account. Works for both confirmed users (numeric ID)
    #  and pending users (alphanumeric ID) who have not yet completed verification.
    #
    # @param user_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_user(user_id: "user_id")
    def delete_user(user_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}"
        end
        CakemailApiClient::DeleteUserResponse.from_json(json_object: response.body)
      end
    end

    # Update a user's profile. All fields are optional — only provided fields
    #  are updated. To change a password, the user's current password must be
    #  verified unless the caller has admin-level override permissions.
    #
    # @param user_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param first_name [String]
    # @param last_name [String]
    # @param title [String] Job title
    # @param office_phone [String] Office phone number
    # @param mobile_phone [String] Mobile phone number (digits only)
    # @param language [CakemailApiClient::Languages] Preferred language (e.g. en_US, fr_FR)
    # @param timezone [String] IANA timezone identifier (e.g. America/Montreal)
    # @param password [Hash] Request of type CakemailApiClient::ChangePassword, as a Hash
    #   * :current (String)
    #   * :new (String)
    #   * :password_strength_requirement (CakemailApiClient::PasswordStrengthRequirement)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_user(user_id: "user_id")
    def patch_user(user_id:, account_id: nil, first_name: nil, last_name: nil, title: nil, office_phone: nil,
                   mobile_phone: nil, language: nil, timezone: nil, password: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            first_name: first_name,
            last_name: last_name,
            title: title,
            office_phone: office_phone,
            mobile_phone: mobile_phone,
            language: language,
            timezone: timezone,
            password: password
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}"
        end
        CakemailApiClient::PatchUserResponse.from_json(json_object: response.body)
      end
    end

    # Suspend a user, preventing them from logging in or performing any actions.
    #  The user's data is preserved and can be restored by unsuspending.
    #
    # @param user_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuspendUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.suspend_user(user_id: 1)
    def suspend_user(user_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/suspend"
        end
        CakemailApiClient::SuspendUserResponse.from_json(json_object: response.body)
      end
    end

    # Restore a previously suspended user, allowing them to log in and
    #  perform actions again.
    #
    # @param user_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuspendUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unsuspend_user(user_id: 1)
    def unsuspend_user(user_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/unsuspend"
        end
        CakemailApiClient::SuspendUserResponse.from_json(json_object: response.body)
      end
    end

    # Confirm a pending user using the confirmation hash from the verification
    #  email. The user must set a password that meets the account's strength
    #  requirements. Once confirmed, the user can log in and access the platform.
    #
    # @param user_id [String]
    # @param confirmation [String] Confirmation hash from the verification email
    # @param password [String] Password to set for the new account (minimum 8 characters)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ConfirmUserResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.confirm_user(
    #    user_id: "user_id",
    #    confirmation: "confirmation",
    #    password: "password"
    #  )
    def confirm_user(user_id:, confirmation:, password:, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            confirmation: confirmation,
            password: password
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/confirm"
        end
        CakemailApiClient::ConfirmUserResponse.from_json(json_object: response.body)
      end
    end

    # Resend the verification email to a pending user who has not yet confirmed
    #  their account. Rate-limited to prevent abuse.
    #
    # @param user_id [String]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResendUserVerificationEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.resend_user_verification(user_id: "user_id")
    def resend_user_verification(user_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/#{user_id}/resend-verification-email"
        end
        CakemailApiClient::ResendUserVerificationEmailResponse.from_json(json_object: response.body)
      end
    end

    # List all multi-factor authentication methods configured for the
    #  authenticated user, including their type and activation status.
    #
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ListMfaResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_mfa
    def list_mfa(page: nil, per_page: nil, with_count: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "page": page,
            "per_page": per_page,
            "with_count": with_count
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa"
        end
        CakemailApiClient::ListMfaResponse.from_json(json_object: response.body)
      end
    end

    # Register a new MFA method for the authenticated user. Currently supports
    #  TOTP (time-based one-time password) via authenticator apps. Returns a
    #  QR code and secret key for setup. The method must be activated with a
    #  valid code before it takes effect.
    #
    # @param type [CakemailApiClient::MFA_TYPE]
    # @param description [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateMfaResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_mfa(type: "totp")
    def create_mfa(type:, description: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            type: type,
            description: description
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa"
        end
        CakemailApiClient::CreateMfaResponse.from_json(json_object: response.body)
      end
    end

    # Activate a previously registered MFA method by verifying a code generated
    #  by the authenticator app. Once activated, the user will be required to
    #  complete an MFA challenge on every login.
    #
    # @param mfa_id [String]
    # @param code [String] 6 digit code from this MFA method
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ActivateMfaResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.activate_mfa(mfa_id: "mfa_id", code: "code")
    def activate_mfa(mfa_id:, code:, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), code: code }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa/#{mfa_id}/activate"
        end
        CakemailApiClient::ActivateMfaResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the MFA recovery codes for the authenticated user. Recovery codes
    #  are single-use codes that can be used to log in if the user loses access
    #  to their authenticator app. Each code is a 12-character hexadecimal string.
    #
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::RecoveryCodesResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_mfa_recovery_codes
    def get_mfa_recovery_codes(request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa-recovery-codes"
        end
        CakemailApiClient::RecoveryCodesResponse.from_json(json_object: response.body)
      end
    end

    # Get a URL to the MFA management portal where the user can manage their
    #  authentication methods. Optionally provide a `return_url` to redirect
    #  the user back after they complete their changes.
    #
    # @param return_url [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::GetMfaPortalResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_mfa_portal
    def get_mfa_portal(return_url: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "return_url": return_url }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa-portal"
        end
        CakemailApiClient::GetMfaPortalResponse.from_json(json_object: response.body)
      end
    end

    # Remove an MFA method from the authenticated user's account. If this is
    #  the user's only active MFA method, MFA will be disabled for their account.
    #
    # @param mfa_id [String]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteMfaResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_mfa(mfa_id: "mfa_id")
    def delete_mfa(mfa_id:, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/users/self/mfa/#{mfa_id}"
        end
        CakemailApiClient::DeleteMfaResponse.from_json(json_object: response.body)
      end
    end
  end
end
