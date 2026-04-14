# frozen_string_literal: true

require_relative "signature_hash_function"
require "ostruct"
require "json"

module CakemailApiClient
  class SignatureInfo
    # @return [String] Signing key for webhook verification
    attr_reader :key
    # @return [CakemailApiClient::SIGNATURE_HASH_FUNCTION] Hash function used for signing
    attr_reader :hash_function
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param key [String] Signing key for webhook verification
    # @param hash_function [CakemailApiClient::SIGNATURE_HASH_FUNCTION] Hash function used for signing
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SignatureInfo]
    def initialize(hash_function:, key: OMIT, additional_properties: nil)
      @key = key if key != OMIT
      @hash_function = hash_function
      @additional_properties = additional_properties
      @_field_set = { "key": key, "hash_function": hash_function }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SignatureInfo
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SignatureInfo]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      key = struct["key"]
      hash_function = struct["hash_function"]
      new(
        key: key,
        hash_function: hash_function,
        additional_properties: struct
      )
    end

    # Serialize an instance of SignatureInfo to a JSON object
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
      obj.key&.is_a?(String) != false || raise("Passed value for field obj.key is not the expected type, validation failed.")
      obj.hash_function.is_a?(String) != false || raise("Passed value for field obj.hash_function is not the expected type, validation failed.")
    end
  end
end
