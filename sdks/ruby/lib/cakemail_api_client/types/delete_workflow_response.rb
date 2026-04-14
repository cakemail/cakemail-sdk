# frozen_string_literal: true

require_relative "workflow_response"
require "ostruct"
require "json"

module CakemailApiClient
  class DeleteWorkflowResponse
    # @return [CakemailApiClient::WorkflowResponse]
    attr_reader :data
    # @return [String]
    attr_reader :id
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

    # @param data [CakemailApiClient::WorkflowResponse]
    # @param id [String]
    # @param object [String]
    # @param deleted [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DeleteWorkflowResponse]
    def initialize(data:, id:, object: OMIT, deleted: OMIT, additional_properties: nil)
      @data = data
      @id = id
      @object = object if object != OMIT
      @deleted = deleted if deleted != OMIT
      @additional_properties = additional_properties
      @_field_set = { "data": data, "id": id, "object": object, "deleted": deleted }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of DeleteWorkflowResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DeleteWorkflowResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::WorkflowResponse.from_json(json_object: data)
      end
      id = struct["id"]
      object = struct["object"]
      deleted = struct["deleted"]
      new(
        data: data,
        id: id,
        object: object,
        deleted: deleted,
        additional_properties: struct
      )
    end

    # Serialize an instance of DeleteWorkflowResponse to a JSON object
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
      CakemailApiClient::WorkflowResponse.validate_raw(obj: obj.data)
      obj.id.is_a?(String) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.deleted&.is_a?(Boolean) != false || raise("Passed value for field obj.deleted is not the expected type, validation failed.")
    end
  end
end
