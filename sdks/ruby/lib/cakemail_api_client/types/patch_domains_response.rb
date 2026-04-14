# frozen_string_literal: true

require_relative "domains_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class PatchDomainsResponse
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :patched
    # @return [CakemailApiClient::DomainsFullResponse]
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String]
    # @param patched [Boolean]
    # @param data [CakemailApiClient::DomainsFullResponse]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::PatchDomainsResponse]
    def initialize(data:, object: OMIT, patched: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @patched = patched if patched != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "object": object, "patched": patched, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of PatchDomainsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::PatchDomainsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      object = struct["object"]
      patched = struct["patched"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::DomainsFullResponse.from_json(json_object: data)
      end
      new(
        object: object,
        patched: patched,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of PatchDomainsResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.patched&.is_a?(Boolean) != false || raise("Passed value for field obj.patched is not the expected type, validation failed.")
      CakemailApiClient::DomainsFullResponse.validate_raw(obj: obj.data)
    end
  end
end
