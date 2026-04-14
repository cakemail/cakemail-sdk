# frozen_string_literal: true

require_relative "refresh_grant_type"
require "ostruct"
require "json"

module CakemailApiClient
  class BodyRefreshToken
    # @return [CakemailApiClient::REFRESH_GRANT_TYPE]
    attr_reader :grant_type
    # @return [String]
    attr_reader :refresh_token
    # @return [Integer]
    attr_reader :expiration_seconds
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param grant_type [CakemailApiClient::REFRESH_GRANT_TYPE]
    # @param refresh_token [String]
    # @param expiration_seconds [Integer]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::BodyRefreshToken]
    def initialize(refresh_token:, grant_type: OMIT, expiration_seconds: OMIT, additional_properties: nil)
      @grant_type = grant_type if grant_type != OMIT
      @refresh_token = refresh_token
      @expiration_seconds = expiration_seconds if expiration_seconds != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "grant_type": grant_type,
        "refresh_token": refresh_token,
        "expiration_seconds": expiration_seconds
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of BodyRefreshToken
    #
    # @param json_object [String]
    # @return [CakemailApiClient::BodyRefreshToken]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      grant_type = struct["grant_type"]
      refresh_token = struct["refresh_token"]
      expiration_seconds = struct["expiration_seconds"]
      new(
        grant_type: grant_type,
        refresh_token: refresh_token,
        expiration_seconds: expiration_seconds,
        additional_properties: struct
      )
    end

    # Serialize an instance of BodyRefreshToken to a JSON object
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
      obj.grant_type&.is_a?(String) != false || raise("Passed value for field obj.grant_type is not the expected type, validation failed.")
      obj.refresh_token.is_a?(String) != false || raise("Passed value for field obj.refresh_token is not the expected type, validation failed.")
      obj.expiration_seconds&.is_a?(Integer) != false || raise("Passed value for field obj.expiration_seconds is not the expected type, validation failed.")
    end
  end
end
