# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class CustomAttributeResp
    # @return [String] Attribute name
    attr_reader :name
    # @return [String] Attribute value
    attr_reader :value
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param name [String] Attribute name
    # @param value [String] Attribute value
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CustomAttributeResp]
    def initialize(name:, value: OMIT, additional_properties: nil)
      @name = name
      @value = value if value != OMIT
      @additional_properties = additional_properties
      @_field_set = { "name": name, "value": value }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CustomAttributeResp
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CustomAttributeResp]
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

    # Serialize an instance of CustomAttributeResp to a JSON object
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
      obj.value&.is_a?(String) != false || raise("Passed value for field obj.value is not the expected type, validation failed.")
    end
  end
end
