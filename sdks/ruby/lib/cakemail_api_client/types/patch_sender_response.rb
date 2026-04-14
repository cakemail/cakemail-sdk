# frozen_string_literal: true

require_relative "sender_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class PatchSenderResponse
    # @return [String] Unique identifier of the updated sender
    attr_reader :id
    # @return [Boolean] Whether the sender was updated
    attr_reader :updated
    # @return [String] Object type
    attr_reader :object
    # @return [CakemailApiClient::SenderFullResponse] Updated sender details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier of the updated sender
    # @param updated [Boolean] Whether the sender was updated
    # @param object [String] Object type
    # @param data [CakemailApiClient::SenderFullResponse] Updated sender details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::PatchSenderResponse]
    def initialize(id:, data:, updated: OMIT, object: OMIT, additional_properties: nil)
      @id = id
      @updated = updated if updated != OMIT
      @object = object if object != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "id": id, "updated": updated, "object": object, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of PatchSenderResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::PatchSenderResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      updated = struct["updated"]
      object = struct["object"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::SenderFullResponse.from_json(json_object: data)
      end
      new(
        id: id,
        updated: updated,
        object: object,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of PatchSenderResponse to a JSON object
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
      obj.updated&.is_a?(Boolean) != false || raise("Passed value for field obj.updated is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      CakemailApiClient::SenderFullResponse.validate_raw(obj: obj.data)
    end
  end
end
