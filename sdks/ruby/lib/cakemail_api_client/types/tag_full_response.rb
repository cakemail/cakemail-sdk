# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class TagFullResponse
    # @return [String] Tag value
    attr_reader :tag
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param tag [String] Tag value
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TagFullResponse]
    def initialize(tag:, additional_properties: nil)
      @tag = tag
      @additional_properties = additional_properties
      @_field_set = { "tag": tag }
    end

    # Deserialize a JSON object to an instance of TagFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TagFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      tag = struct["tag"]
      new(tag: tag, additional_properties: struct)
    end

    # Serialize an instance of TagFullResponse to a JSON object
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
    end
  end
end
