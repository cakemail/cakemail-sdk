# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class AddInterestsToMultipleContactsResponse
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether interests were added
    attr_reader :added
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String] Object type
    # @param added [Boolean] Whether interests were added
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AddInterestsToMultipleContactsResponse]
    def initialize(object: OMIT, added: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @added = added if added != OMIT
      @additional_properties = additional_properties
      @_field_set = { "object": object, "added": added }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of
    #  AddInterestsToMultipleContactsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AddInterestsToMultipleContactsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      object = struct["object"]
      added = struct["added"]
      new(
        object: object,
        added: added,
        additional_properties: struct
      )
    end

    # Serialize an instance of AddInterestsToMultipleContactsResponse to a JSON object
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
      obj.added&.is_a?(Boolean) != false || raise("Passed value for field obj.added is not the expected type, validation failed.")
    end
  end
end
