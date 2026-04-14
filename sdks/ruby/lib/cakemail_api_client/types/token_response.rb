# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class TokenResponse
    # @return [String] Bearer token for authenticating API requests
    attr_reader :access_token
    # @return [String] Token type, always "bearer"
    attr_reader :token_type
    # @return [Integer] Token lifetime in seconds
    attr_reader :expires_in
    # @return [String] Token used to obtain a new access token when the current one expires
    attr_reader :refresh_token
    # @return [Array<Integer>] Set of account IDs the authenticated user has access to
    attr_reader :accounts
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param access_token [String] Bearer token for authenticating API requests
    # @param token_type [String] Token type, always "bearer"
    # @param expires_in [Integer] Token lifetime in seconds
    # @param refresh_token [String] Token used to obtain a new access token when the current one expires
    # @param accounts [Array<Integer>] Set of account IDs the authenticated user has access to
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TokenResponse]
    def initialize(access_token:, token_type:, expires_in:, refresh_token:, accounts:, additional_properties: nil)
      @access_token = access_token
      @token_type = token_type
      @expires_in = expires_in
      @refresh_token = refresh_token
      @accounts = accounts
      @additional_properties = additional_properties
      @_field_set = {
        "access_token": access_token,
        "token_type": token_type,
        "expires_in": expires_in,
        "refresh_token": refresh_token,
        "accounts": accounts
      }
    end

    # Deserialize a JSON object to an instance of TokenResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TokenResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      access_token = struct["access_token"]
      token_type = struct["token_type"]
      expires_in = struct["expires_in"]
      refresh_token = struct["refresh_token"]
      accounts = struct["accounts"]
      new(
        access_token: access_token,
        token_type: token_type,
        expires_in: expires_in,
        refresh_token: refresh_token,
        accounts: accounts,
        additional_properties: struct
      )
    end

    # Serialize an instance of TokenResponse to a JSON object
    #
    # @return [String]
    def to_json(*_args)
      @_field_set&.to_json
    end

    # Leveraged for Union-type generation, validate_raw attempts to parse the given
    #  hash and check each fields type against the current object's property
    #  definitions.
    #
    # @param obj [Object]
    # @return [Void]
    def self.validate_raw(obj:)
      obj.access_token.is_a?(String) != false || raise("Passed value for field obj.access_token is not the expected type, validation failed.")
      obj.token_type.is_a?(String) != false || raise("Passed value for field obj.token_type is not the expected type, validation failed.")
      obj.expires_in.is_a?(Integer) != false || raise("Passed value for field obj.expires_in is not the expected type, validation failed.")
      obj.refresh_token.is_a?(String) != false || raise("Passed value for field obj.refresh_token is not the expected type, validation failed.")
      obj.accounts.is_a?(Array) != false || raise("Passed value for field obj.accounts is not the expected type, validation failed.")
    end
  end
end
