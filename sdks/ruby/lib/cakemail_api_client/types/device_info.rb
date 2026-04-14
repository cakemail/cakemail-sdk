# frozen_string_literal: true

require_relative "device_family_enum"
require "ostruct"
require "json"

module CakemailApiClient
  class DeviceInfo
    # @return [CakemailApiClient::DeviceFamilyEnum] Device type (pc, mobile, tablet)
    attr_reader :family
    # @return [String] Device manufacturer
    attr_reader :brand
    # @return [String] Device model name
    attr_reader :model
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param family [CakemailApiClient::DeviceFamilyEnum] Device type (pc, mobile, tablet)
    # @param brand [String] Device manufacturer
    # @param model [String] Device model name
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DeviceInfo]
    def initialize(family: OMIT, brand: OMIT, model: OMIT, additional_properties: nil)
      @family = family if family != OMIT
      @brand = brand if brand != OMIT
      @model = model if model != OMIT
      @additional_properties = additional_properties
      @_field_set = { "family": family, "brand": brand, "model": model }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of DeviceInfo
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DeviceInfo]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      family = struct["family"]
      brand = struct["brand"]
      model = struct["model"]
      new(
        family: family,
        brand: brand,
        model: model,
        additional_properties: struct
      )
    end

    # Serialize an instance of DeviceInfo to a JSON object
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
      obj.family&.is_a?(CakemailApiClient::DeviceFamilyEnum) != false || raise("Passed value for field obj.family is not the expected type, validation failed.")
      obj.brand&.is_a?(String) != false || raise("Passed value for field obj.brand is not the expected type, validation failed.")
      obj.model&.is_a?(String) != false || raise("Passed value for field obj.model is not the expected type, validation failed.")
    end
  end
end
