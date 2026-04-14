# frozen_string_literal: true

require_relative "password_grant_type"
require "ostruct"
require "json"

module CakemailApiClient
  class BodyCreateToken
    # @return [CakemailApiClient::PasswordGrantType]
    attr_reader :grant_type
    # @return [String]
    attr_reader :username
    # @return [String]
    attr_reader :password
    # @return [Integer]
    attr_reader :account_id
    # @return [String]
    attr_reader :scopes
    # @return [Integer]
    attr_reader :expiration_seconds
    # @return [String]
    attr_reader :refresh_token
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param grant_type [CakemailApiClient::PasswordGrantType]
    # @param username [String]
    # @param password [String]
    # @param account_id [Integer]
    # @param scopes [String]
    # @param expiration_seconds [Integer]
    # @param refresh_token [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::BodyCreateToken]
    def initialize(grant_type: OMIT, username: OMIT, password: OMIT, account_id: OMIT, scopes: OMIT,
                   expiration_seconds: OMIT, refresh_token: OMIT, additional_properties: nil)
      @grant_type = grant_type if grant_type != OMIT
      @username = username if username != OMIT
      @password = password if password != OMIT
      @account_id = account_id if account_id != OMIT
      @scopes = scopes if scopes != OMIT
      @expiration_seconds = expiration_seconds if expiration_seconds != OMIT
      @refresh_token = refresh_token if refresh_token != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "grant_type": grant_type,
        "username": username,
        "password": password,
        "account_id": account_id,
        "scopes": scopes,
        "expiration_seconds": expiration_seconds,
        "refresh_token": refresh_token
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of BodyCreateToken
    #
    # @param json_object [String]
    # @return [CakemailApiClient::BodyCreateToken]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      grant_type = struct["grant_type"]
      username = struct["username"]
      password = struct["password"]
      account_id = struct["account_id"]
      scopes = struct["scopes"]
      expiration_seconds = struct["expiration_seconds"]
      refresh_token = struct["refresh_token"]
      new(
        grant_type: grant_type,
        username: username,
        password: password,
        account_id: account_id,
        scopes: scopes,
        expiration_seconds: expiration_seconds,
        refresh_token: refresh_token,
        additional_properties: struct
      )
    end

    # Serialize an instance of BodyCreateToken to a JSON object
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
      obj.grant_type&.is_a?(CakemailApiClient::PasswordGrantType) != false || raise("Passed value for field obj.grant_type is not the expected type, validation failed.")
      obj.username&.is_a?(String) != false || raise("Passed value for field obj.username is not the expected type, validation failed.")
      obj.password&.is_a?(String) != false || raise("Passed value for field obj.password is not the expected type, validation failed.")
      obj.account_id&.is_a?(Integer) != false || raise("Passed value for field obj.account_id is not the expected type, validation failed.")
      obj.scopes&.is_a?(String) != false || raise("Passed value for field obj.scopes is not the expected type, validation failed.")
      obj.expiration_seconds&.is_a?(Integer) != false || raise("Passed value for field obj.expiration_seconds is not the expected type, validation failed.")
      obj.refresh_token&.is_a?(String) != false || raise("Passed value for field obj.refresh_token is not the expected type, validation failed.")
    end
  end
end
