# frozen_string_literal: true

require_relative "account_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class PatchAccountResponse
    # @return [CakemailApiClient::AccountFullResponse]
    attr_reader :data
    # @return [Array<Hash{String => Object}>]
    attr_reader :warnings
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param data [CakemailApiClient::AccountFullResponse]
    # @param warnings [Array<Hash{String => Object}>]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::PatchAccountResponse]
    def initialize(data:, warnings: OMIT, additional_properties: nil)
      @data = data
      @warnings = warnings if warnings != OMIT
      @additional_properties = additional_properties
      @_field_set = { "data": data, "warnings": warnings }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of PatchAccountResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::PatchAccountResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::AccountFullResponse.from_json(json_object: data)
      end
      warnings = struct["warnings"]
      new(
        data: data,
        warnings: warnings,
        additional_properties: struct
      )
    end

    # Serialize an instance of PatchAccountResponse to a JSON object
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
      CakemailApiClient::AccountFullResponse.validate_raw(obj: obj.data)
      obj.warnings&.is_a?(Array) != false || raise("Passed value for field obj.warnings is not the expected type, validation failed.")
    end
  end
end
