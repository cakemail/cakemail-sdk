# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ActivateWorkflowResponse
    # @return [String]
    attr_reader :id
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :activated
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String]
    # @param object [String]
    # @param activated [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ActivateWorkflowResponse]
    def initialize(id:, object: OMIT, activated: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @activated = activated if activated != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "activated": activated }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ActivateWorkflowResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ActivateWorkflowResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      object = struct["object"]
      activated = struct["activated"]
      new(
        id: id,
        object: object,
        activated: activated,
        additional_properties: struct
      )
    end

    # Serialize an instance of ActivateWorkflowResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.activated&.is_a?(Boolean) != false || raise("Passed value for field obj.activated is not the expected type, validation failed.")
    end
  end
end
