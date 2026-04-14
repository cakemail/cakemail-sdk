# frozen_string_literal: true

require_relative "custom_attribute_type"
require "ostruct"
require "json"

module CakemailApiClient
  # One List
  class CustomAttributeFullResponse
    # @return [String] Name of the custom attribute
    attr_reader :name
    # @return [CakemailApiClient::CustomAttributeType] Data type of the custom attribute
    attr_reader :type
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param name [String] Name of the custom attribute
    # @param type [CakemailApiClient::CustomAttributeType] Data type of the custom attribute
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CustomAttributeFullResponse]
    def initialize(name: OMIT, type: OMIT, additional_properties: nil)
      @name = name if name != OMIT
      @type = type if type != OMIT
      @additional_properties = additional_properties
      @_field_set = { "name": name, "type": type }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CustomAttributeFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CustomAttributeFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      name = struct["name"]
      type = struct["type"]
      new(
        name: name,
        type: type,
        additional_properties: struct
      )
    end

    # Serialize an instance of CustomAttributeFullResponse to a JSON object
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
      obj.name&.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.type&.is_a?(CakemailApiClient::CustomAttributeType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
    end
  end
end
