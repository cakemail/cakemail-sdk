# frozen_string_literal: true

require_relative "custom_attribute_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class CreateAttributeResponse
    # @return [String] Name of the created custom attribute
    attr_reader :name
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the attribute was created
    attr_reader :created
    # @return [CakemailApiClient::CustomAttributeFullResponse] Created custom attribute details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param name [String] Name of the created custom attribute
    # @param object [String] Object type
    # @param created [Boolean] Whether the attribute was created
    # @param data [CakemailApiClient::CustomAttributeFullResponse] Created custom attribute details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CreateAttributeResponse]
    def initialize(name:, data:, object: OMIT, created: OMIT, additional_properties: nil)
      @name = name
      @object = object if object != OMIT
      @created = created if created != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "name": name, "object": object, "created": created, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CreateAttributeResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CreateAttributeResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      name = struct["name"]
      object = struct["object"]
      created = struct["created"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::CustomAttributeFullResponse.from_json(json_object: data)
      end
      new(
        name: name,
        object: object,
        created: created,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of CreateAttributeResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.created&.is_a?(Boolean) != false || raise("Passed value for field obj.created is not the expected type, validation failed.")
      CakemailApiClient::CustomAttributeFullResponse.validate_raw(obj: obj.data)
    end
  end
end
