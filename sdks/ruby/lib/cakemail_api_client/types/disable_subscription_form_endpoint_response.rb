# frozen_string_literal: true

require_relative "subscription_form_endpoint_response"
require "ostruct"
require "json"

module CakemailApiClient
  class DisableSubscriptionFormEndpointResponse
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :enabled
    # @return [CakemailApiClient::SubscriptionFormEndpointResponse]
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String]
    # @param enabled [Boolean]
    # @param data [CakemailApiClient::SubscriptionFormEndpointResponse]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DisableSubscriptionFormEndpointResponse]
    def initialize(data:, object: OMIT, enabled: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @enabled = enabled if enabled != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "object": object, "enabled": enabled, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of
    #  DisableSubscriptionFormEndpointResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DisableSubscriptionFormEndpointResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      object = struct["object"]
      enabled = struct["enabled"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::SubscriptionFormEndpointResponse.from_json(json_object: data)
      end
      new(
        object: object,
        enabled: enabled,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of DisableSubscriptionFormEndpointResponse to a JSON
    #  object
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
      CakemailApiClient::SubscriptionFormEndpointResponse.validate_raw(obj: obj.data)
    end
  end
end
