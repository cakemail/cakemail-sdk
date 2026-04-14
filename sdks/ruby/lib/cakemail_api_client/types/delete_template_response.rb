# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class DeleteTemplateResponse
    # @return [Integer] ID of the deleted template
    attr_reader :id
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the template was deleted
    attr_reader :deleted
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] ID of the deleted template
    # @param object [String] Object type
    # @param deleted [Boolean] Whether the template was deleted
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DeleteTemplateResponse]
    def initialize(id:, object: OMIT, deleted: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @deleted = deleted if deleted != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "deleted": deleted }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of DeleteTemplateResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DeleteTemplateResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      object = struct["object"]
      deleted = struct["deleted"]
      new(
        id: id,
        object: object,
        deleted: deleted,
        additional_properties: struct
      )
    end

    # Serialize an instance of DeleteTemplateResponse to a JSON object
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
      obj.id.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.deleted&.is_a?(Boolean) != false || raise("Passed value for field obj.deleted is not the expected type, validation failed.")
    end
  end
end
