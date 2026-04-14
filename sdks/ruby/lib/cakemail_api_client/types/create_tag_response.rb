# frozen_string_literal: true

require_relative "tag_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class CreateTagResponse
    # @return [String] Tag value
    attr_reader :tag
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the tag was created
    attr_reader :created
    # @return [CakemailApiClient::TagFullResponse] Created tag details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param tag [String] Tag value
    # @param object [String] Object type
    # @param created [Boolean] Whether the tag was created
    # @param data [CakemailApiClient::TagFullResponse] Created tag details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CreateTagResponse]
    def initialize(tag:, object: OMIT, created: OMIT, data: OMIT, additional_properties: nil)
      @tag = tag
      @object = object if object != OMIT
      @created = created if created != OMIT
      @data = data if data != OMIT
      @additional_properties = additional_properties
      @_field_set = { "tag": tag, "object": object, "created": created, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CreateTagResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CreateTagResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      tag = struct["tag"]
      object = struct["object"]
      created = struct["created"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::TagFullResponse.from_json(json_object: data)
      end
      new(
        tag: tag,
        object: object,
        created: created,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of CreateTagResponse to a JSON object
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
      obj.created&.is_a?(Boolean) != false || raise("Passed value for field obj.created is not the expected type, validation failed.")
      obj.data.nil? || CakemailApiClient::TagFullResponse.validate_raw(obj: obj.data)
    end
  end
end
