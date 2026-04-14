# frozen_string_literal: true

require_relative "tag_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class PatchTagResponse
    # @return [String] Tag value
    attr_reader :tag
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the tag was updated
    attr_reader :updated
    # @return [CakemailApiClient::TagFullResponse] Updated tag details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param tag [String] Tag value
    # @param object [String] Object type
    # @param updated [Boolean] Whether the tag was updated
    # @param data [CakemailApiClient::TagFullResponse] Updated tag details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::PatchTagResponse]
    def initialize(tag:, data:, object: OMIT, updated: OMIT, additional_properties: nil)
      @tag = tag
      @object = object if object != OMIT
      @updated = updated if updated != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "tag": tag, "object": object, "updated": updated, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of PatchTagResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::PatchTagResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      tag = struct["tag"]
      object = struct["object"]
      updated = struct["updated"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::TagFullResponse.from_json(json_object: data)
      end
      new(
        tag: tag,
        object: object,
        updated: updated,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of PatchTagResponse to a JSON object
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
      obj.updated&.is_a?(Boolean) != false || raise("Passed value for field obj.updated is not the expected type, validation failed.")
      CakemailApiClient::TagFullResponse.validate_raw(obj: obj.data)
    end
  end
end
