# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/api_version"
require_relative "../types/body_create_token"
require_relative "types/create_token_response"
require_relative "../types/body_refresh_token"
require_relative "../types/token_response"
require_relative "../types/scope"
require "async"

module CakemailApiClient
  class TokenClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::TokenClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # **Authentication**
    #  The API uses OAuth 2.0 Resource Owner Password Credentials Grant to authenticate
    #  users. This grant type is suitable for clients that have direct access to the
    #  user's credentials. The client sends the user's credentials to the server and
    #  receives an access token and a refresh token in return.
    #  _Access and Refresh tokens are sensitive data and must be stored securely._
    #  **Creating a token**
    #  When the `grant_type` is set to `password`, the endpoint will authenticate the
    #  user using the provided username and password. If the user is authenticated
    #  successfully, the endpoint will generate an access token and a refresh token.
    #  The access token is used to authenticate requests to other endpoints, while the
    #  refresh token is used to obtain a new access token when the current one expires.
    #  The refresh token is a long-lived token that can be used to obtain a new access
    #  token when the current one expires. Refresh tokens cannot be used as access
    #  tokens.
    #  **Multi-Factor Authentication**
    #  If the user account is protected by multi-factor authentication (MFA), the
    #  endpoint will respond with a `401 Unauthorized` status and include a `challenge`
    #  field in the response body. This field contains a unique identifier. To complete
    #  the token creation, the client must complete the challenge by sending a request
    #  to the `/token/challenge` endpoint.
    #  **Refreshing a token**
    #  When the `grant_type` is set to `refresh_token`, the endpoint will refresh the
    #  access token using the provided refresh token.
    #
    # @param version [CakemailApiClient::ApiVersion]
    # @param request [Hash] Request of type CakemailApiClient::BodyCreateToken, as a Hash
    #   * :grant_type (CakemailApiClient::PasswordGrantType)
    #   * :username (String)
    #   * :password (String)
    #   * :account_id (Integer)
    #   * :scopes (String)
    #   * :expiration_seconds (Integer)
    #   * :refresh_token (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TokenResponse, CakemailApiClient::ChallengeResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_token(request: {  })
    def create_token(request:, version: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "version": version }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/token"
      end
      CakemailApiClient::Token::CreateTokenResponse.from_json(json_object: response.body)
    end

    # This endpoint is deprecated.  Please see the "Create or Refresh a Token"
    #  endpoint instead.
    #
    # @param version [CakemailApiClient::ApiVersion]
    # @param request [Hash] Request of type CakemailApiClient::BodyRefreshToken, as a Hash
    #   * :grant_type (CakemailApiClient::REFRESH_GRANT_TYPE)
    #   * :refresh_token (String)
    #   * :expiration_seconds (Integer)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TokenResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.refresh_token(request: { refresh_token: "refresh_token" })
    def refresh_token(request:, version: nil, request_options: nil)
      response = @request_client.conn.put do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "version": version }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/token"
      end
      CakemailApiClient::TokenResponse.from_json(json_object: response.body)
    end

    # This endpoint serves to complete the MFA (multi-factor authentication)
    #  challenge and return an access and refresh token pair. The complete login
    #  sequence for an MFA-enabled user is as follows:
    #  1. The client sends a POST request to `/token` with the `username` and
    #  `password` in the request body.
    #  2. The API returns a `challenge` in the response body.
    #  3. The client sends a POST request to `/token/challenge` with the
    #  `challenge` and `code` in the request body.
    #  4. The API returns an `access_token` and `refresh_token` in the response
    #  body.
    #  **Access and Refresh tokens should be treated as sensitive data and should
    #  be stored securely.**
    #
    # @param challenge [String]
    # @param code [String] Recovery code
    # @param scopes [Array<CakemailApiClient::Scope>]
    # @param expiration_seconds [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TokenResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_token_from_challenge(challenge: "challenge", code: "code")
    def create_token_from_challenge(challenge:, code:, scopes: nil, expiration_seconds: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          challenge: challenge,
          code: code,
          scopes: scopes,
          expiration_seconds: expiration_seconds
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/token/challenge"
      end
      CakemailApiClient::TokenResponse.from_json(json_object: response.body)
    end
  end

  class AsyncTokenClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncTokenClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # **Authentication**
    #  The API uses OAuth 2.0 Resource Owner Password Credentials Grant to authenticate
    #  users. This grant type is suitable for clients that have direct access to the
    #  user's credentials. The client sends the user's credentials to the server and
    #  receives an access token and a refresh token in return.
    #  _Access and Refresh tokens are sensitive data and must be stored securely._
    #  **Creating a token**
    #  When the `grant_type` is set to `password`, the endpoint will authenticate the
    #  user using the provided username and password. If the user is authenticated
    #  successfully, the endpoint will generate an access token and a refresh token.
    #  The access token is used to authenticate requests to other endpoints, while the
    #  refresh token is used to obtain a new access token when the current one expires.
    #  The refresh token is a long-lived token that can be used to obtain a new access
    #  token when the current one expires. Refresh tokens cannot be used as access
    #  tokens.
    #  **Multi-Factor Authentication**
    #  If the user account is protected by multi-factor authentication (MFA), the
    #  endpoint will respond with a `401 Unauthorized` status and include a `challenge`
    #  field in the response body. This field contains a unique identifier. To complete
    #  the token creation, the client must complete the challenge by sending a request
    #  to the `/token/challenge` endpoint.
    #  **Refreshing a token**
    #  When the `grant_type` is set to `refresh_token`, the endpoint will refresh the
    #  access token using the provided refresh token.
    #
    # @param version [CakemailApiClient::ApiVersion]
    # @param request [Hash] Request of type CakemailApiClient::BodyCreateToken, as a Hash
    #   * :grant_type (CakemailApiClient::PasswordGrantType)
    #   * :username (String)
    #   * :password (String)
    #   * :account_id (Integer)
    #   * :scopes (String)
    #   * :expiration_seconds (Integer)
    #   * :refresh_token (String)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TokenResponse, CakemailApiClient::ChallengeResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_token(request: {  })
    def create_token(request:, version: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "version": version }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/token"
        end
        CakemailApiClient::Token::CreateTokenResponse.from_json(json_object: response.body)
      end
    end

    # This endpoint is deprecated.  Please see the "Create or Refresh a Token"
    #  endpoint instead.
    #
    # @param version [CakemailApiClient::ApiVersion]
    # @param request [Hash] Request of type CakemailApiClient::BodyRefreshToken, as a Hash
    #   * :grant_type (CakemailApiClient::REFRESH_GRANT_TYPE)
    #   * :refresh_token (String)
    #   * :expiration_seconds (Integer)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TokenResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.refresh_token(request: { refresh_token: "refresh_token" })
    def refresh_token(request:, version: nil, request_options: nil)
      Async do
        response = @request_client.conn.put do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "version": version }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/token"
        end
        CakemailApiClient::TokenResponse.from_json(json_object: response.body)
      end
    end

    # This endpoint serves to complete the MFA (multi-factor authentication)
    #  challenge and return an access and refresh token pair. The complete login
    #  sequence for an MFA-enabled user is as follows:
    #  1. The client sends a POST request to `/token` with the `username` and
    #  `password` in the request body.
    #  2. The API returns a `challenge` in the response body.
    #  3. The client sends a POST request to `/token/challenge` with the
    #  `challenge` and `code` in the request body.
    #  4. The API returns an `access_token` and `refresh_token` in the response
    #  body.
    #  **Access and Refresh tokens should be treated as sensitive data and should
    #  be stored securely.**
    #
    # @param challenge [String]
    # @param code [String] Recovery code
    # @param scopes [Array<CakemailApiClient::Scope>]
    # @param expiration_seconds [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::TokenResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_token_from_challenge(challenge: "challenge", code: "code")
    def create_token_from_challenge(challenge:, code:, scopes: nil, expiration_seconds: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            challenge: challenge,
            code: code,
            scopes: scopes,
            expiration_seconds: expiration_seconds
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/token/challenge"
        end
        CakemailApiClient::TokenResponse.from_json(json_object: response.body)
      end
    end
  end
end
