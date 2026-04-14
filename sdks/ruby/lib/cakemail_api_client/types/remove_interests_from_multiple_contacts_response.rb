# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class RemoveInterestsFromMultipleContactsResponse
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether interests were removed
    attr_reader :removed
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String] Object type
    # @param removed [Boolean] Whether interests were removed
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::RemoveInterestsFromMultipleContactsResponse]
    def initialize(object: OMIT, removed: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @removed = removed if removed != OMIT
      @additional_properties = additional_properties
      @_field_set = { "object": object, "removed": removed }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of
    #  RemoveInterestsFromMultipleContactsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::RemoveInterestsFromMultipleContactsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      object = struct["object"]
      removed = struct["removed"]
      new(
        object: object,
        removed: removed,
        additional_properties: struct
      )
    end

    # Serialize an instance of RemoveInterestsFromMultipleContactsResponse to a JSON
    #  object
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
      obj.removed&.is_a?(Boolean) != false || raise("Passed value for field obj.removed is not the expected type, validation failed.")
    end
  end
end
