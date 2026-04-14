# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class DeleteSenderResponse
    # @return [String] Unique identifier of the deleted sender
    attr_reader :id
    # @return [Boolean] Whether the sender was deleted
    attr_reader :deleted
    # @return [String] Object type
    attr_reader :object
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier of the deleted sender
    # @param deleted [Boolean] Whether the sender was deleted
    # @param object [String] Object type
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DeleteSenderResponse]
    def initialize(id:, deleted: OMIT, object: OMIT, additional_properties: nil)
      @id = id
      @deleted = deleted if deleted != OMIT
      @object = object if object != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "deleted": deleted, "object": object }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of DeleteSenderResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DeleteSenderResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      deleted = struct["deleted"]
      object = struct["object"]
      new(
        id: id,
        deleted: deleted,
        object: object,
        additional_properties: struct
      )
    end

    # Serialize an instance of DeleteSenderResponse to a JSON object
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
      obj.id.is_a?(String) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.deleted&.is_a?(Boolean) != false || raise("Passed value for field obj.deleted is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
    end
  end
end
