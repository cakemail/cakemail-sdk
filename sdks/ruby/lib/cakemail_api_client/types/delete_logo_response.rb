# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class DeleteLogoResponse
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :deleted
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String]
    # @param deleted [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DeleteLogoResponse]
    def initialize(object: OMIT, deleted: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @deleted = deleted if deleted != OMIT
      @additional_properties = additional_properties
      @_field_set = { "object": object, "deleted": deleted }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of DeleteLogoResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DeleteLogoResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      object = struct["object"]
      deleted = struct["deleted"]
      new(
        object: object,
        deleted: deleted,
        additional_properties: struct
      )
    end

    # Serialize an instance of DeleteLogoResponse to a JSON object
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
      obj.deleted&.is_a?(Boolean) != false || raise("Passed value for field obj.deleted is not the expected type, validation failed.")
    end
  end
end
