# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class UntagMultipleContactsResponse
    # @return [Boolean]
    attr_reader :untagged
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param untagged [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UntagMultipleContactsResponse]
    def initialize(untagged: OMIT, additional_properties: nil)
      @untagged = untagged if untagged != OMIT
      @additional_properties = additional_properties
      @_field_set = { "untagged": untagged }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UntagMultipleContactsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UntagMultipleContactsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      untagged = struct["untagged"]
      new(untagged: untagged, additional_properties: struct)
    end

    # Serialize an instance of UntagMultipleContactsResponse to a JSON object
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
      obj.untagged&.is_a?(Boolean) != false || raise("Passed value for field obj.untagged is not the expected type, validation failed.")
    end
  end
end
