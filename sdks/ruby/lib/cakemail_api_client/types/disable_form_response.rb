# frozen_string_literal: true

require_relative "enhanced_form_response"
require "ostruct"
require "json"

module CakemailApiClient
  class DisableFormResponse
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the form is enabled
    attr_reader :enabled
    # @return [CakemailApiClient::EnhancedFormResponse] Disabled form details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String] Object type
    # @param enabled [Boolean] Whether the form is enabled
    # @param data [CakemailApiClient::EnhancedFormResponse] Disabled form details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DisableFormResponse]
    def initialize(data:, object: OMIT, enabled: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @enabled = enabled if enabled != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "object": object, "enabled": enabled, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of DisableFormResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DisableFormResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      object = struct["object"]
      enabled = struct["enabled"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::EnhancedFormResponse.from_json(json_object: data)
      end
      new(
        object: object,
        enabled: enabled,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of DisableFormResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.enabled&.is_a?(Boolean) != false || raise("Passed value for field obj.enabled is not the expected type, validation failed.")
      CakemailApiClient::EnhancedFormResponse.validate_raw(obj: obj.data)
    end
  end
end
