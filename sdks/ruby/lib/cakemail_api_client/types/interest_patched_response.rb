# frozen_string_literal: true

require_relative "interest_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class InterestPatchedResponse
    # @return [String] Object type
    attr_reader :object
    # @return [CakemailApiClient::InterestFullResponse] Patched interest details
    attr_reader :data
    # @return [Boolean] Whether the interest was patched
    attr_reader :patched
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String] Object type
    # @param data [CakemailApiClient::InterestFullResponse] Patched interest details
    # @param patched [Boolean] Whether the interest was patched
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::InterestPatchedResponse]
    def initialize(data:, object: OMIT, patched: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @data = data
      @patched = patched if patched != OMIT
      @additional_properties = additional_properties
      @_field_set = { "object": object, "data": data, "patched": patched }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of InterestPatchedResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::InterestPatchedResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      object = struct["object"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::InterestFullResponse.from_json(json_object: data)
      end
      patched = struct["patched"]
      new(
        object: object,
        data: data,
        patched: patched,
        additional_properties: struct
      )
    end

    # Serialize an instance of InterestPatchedResponse to a JSON object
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
      CakemailApiClient::InterestFullResponse.validate_raw(obj: obj.data)
      obj.patched&.is_a?(Boolean) != false || raise("Passed value for field obj.patched is not the expected type, validation failed.")
    end
  end
end
