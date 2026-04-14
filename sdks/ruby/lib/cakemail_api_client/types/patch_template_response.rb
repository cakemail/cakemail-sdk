# frozen_string_literal: true

require_relative "template_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class PatchTemplateResponse
    # @return [Integer] ID of the updated template
    attr_reader :id
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the template was updated
    attr_reader :updated
    # @return [CakemailApiClient::TemplateFullResponse] Updated template details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] ID of the updated template
    # @param object [String] Object type
    # @param updated [Boolean] Whether the template was updated
    # @param data [CakemailApiClient::TemplateFullResponse] Updated template details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::PatchTemplateResponse]
    def initialize(id:, data:, object: OMIT, updated: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @updated = updated if updated != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "updated": updated, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of PatchTemplateResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::PatchTemplateResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      object = struct["object"]
      updated = struct["updated"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::TemplateFullResponse.from_json(json_object: data)
      end
      new(
        id: id,
        object: object,
        updated: updated,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of PatchTemplateResponse to a JSON object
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
      obj.updated&.is_a?(Boolean) != false || raise("Passed value for field obj.updated is not the expected type, validation failed.")
      CakemailApiClient::TemplateFullResponse.validate_raw(obj: obj.data)
    end
  end
end
