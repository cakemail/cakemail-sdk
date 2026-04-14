# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class AdditionalEmailHeader
    # @return [String] Header name (cc and bcc are not allowed)
    attr_reader :name
    # @return [String] Header value
    attr_reader :value
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param name [String] Header name (cc and bcc are not allowed)
    # @param value [String] Header value
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AdditionalEmailHeader]
    def initialize(name:, value:, additional_properties: nil)
      @name = name
      @value = value
      @additional_properties = additional_properties
      @_field_set = { "name": name, "value": value }
    end

    # Deserialize a JSON object to an instance of AdditionalEmailHeader
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AdditionalEmailHeader]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      name = struct["name"]
      value = struct["value"]
      new(
        name: name,
        value: value,
        additional_properties: struct
      )
    end

    # Serialize an instance of AdditionalEmailHeader to a JSON object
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
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.value.is_a?(String) != false || raise("Passed value for field obj.value is not the expected type, validation failed.")
    end
  end
end
