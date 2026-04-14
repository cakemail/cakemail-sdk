# frozen_string_literal: true

require_relative "sender_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class CreateSenderResponse
    # @return [String] Unique identifier of the created sender
    attr_reader :id
    # @return [Boolean] Whether the sender was created
    attr_reader :created
    # @return [String] Object type
    attr_reader :object
    # @return [CakemailApiClient::SenderFullResponse] Created sender details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier of the created sender
    # @param created [Boolean] Whether the sender was created
    # @param object [String] Object type
    # @param data [CakemailApiClient::SenderFullResponse] Created sender details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CreateSenderResponse]
    def initialize(id:, data:, created: OMIT, object: OMIT, additional_properties: nil)
      @id = id
      @created = created if created != OMIT
      @object = object if object != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "id": id, "created": created, "object": object, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CreateSenderResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CreateSenderResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      created = struct["created"]
      object = struct["object"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::SenderFullResponse.from_json(json_object: data)
      end
      new(
        id: id,
        created: created,
        object: object,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of CreateSenderResponse to a JSON object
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
      obj.created&.is_a?(Boolean) != false || raise("Passed value for field obj.created is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      CakemailApiClient::SenderFullResponse.validate_raw(obj: obj.data)
    end
  end
end
