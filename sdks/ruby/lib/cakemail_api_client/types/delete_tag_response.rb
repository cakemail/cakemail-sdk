# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class DeleteTagResponse
    # @return [String] Tag value
    attr_reader :tag
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the tag was deleted
    attr_reader :deleted
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param tag [String] Tag value
    # @param object [String] Object type
    # @param deleted [Boolean] Whether the tag was deleted
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DeleteTagResponse]
    def initialize(tag:, object: OMIT, deleted: OMIT, additional_properties: nil)
      @tag = tag
      @object = object if object != OMIT
      @deleted = deleted if deleted != OMIT
      @additional_properties = additional_properties
      @_field_set = { "tag": tag, "object": object, "deleted": deleted }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of DeleteTagResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DeleteTagResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      tag = struct["tag"]
      object = struct["object"]
      deleted = struct["deleted"]
      new(
        tag: tag,
        object: object,
        deleted: deleted,
        additional_properties: struct
      )
    end

    # Serialize an instance of DeleteTagResponse to a JSON object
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
      obj.tag.is_a?(String) != false || raise("Passed value for field obj.tag is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.deleted&.is_a?(Boolean) != false || raise("Passed value for field obj.deleted is not the expected type, validation failed.")
    end
  end
end
