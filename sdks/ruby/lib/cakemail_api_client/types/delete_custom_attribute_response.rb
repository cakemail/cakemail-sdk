# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class DeleteCustomAttributeResponse
    # @return [String] Name of the deleted custom attribute
    attr_reader :name
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the attribute was deleted
    attr_reader :deleted
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param name [String] Name of the deleted custom attribute
    # @param object [String] Object type
    # @param deleted [Boolean] Whether the attribute was deleted
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DeleteCustomAttributeResponse]
    def initialize(name:, object: OMIT, deleted: OMIT, additional_properties: nil)
      @name = name
      @object = object if object != OMIT
      @deleted = deleted if deleted != OMIT
      @additional_properties = additional_properties
      @_field_set = { "name": name, "object": object, "deleted": deleted }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of DeleteCustomAttributeResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DeleteCustomAttributeResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      name = struct["name"]
      object = struct["object"]
      deleted = struct["deleted"]
      new(
        name: name,
        object: object,
        deleted: deleted,
        additional_properties: struct
      )
    end

    # Serialize an instance of DeleteCustomAttributeResponse to a JSON object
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
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.deleted&.is_a?(Boolean) != false || raise("Passed value for field obj.deleted is not the expected type, validation failed.")
    end
  end
end
