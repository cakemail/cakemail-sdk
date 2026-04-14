# frozen_string_literal: true

require_relative "subscription_form_endpoint_response"
require "ostruct"
require "json"

module CakemailApiClient
  class DeleteSubscriptionFormEndpointResponse
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :deleted
    # @return [CakemailApiClient::SubscriptionFormEndpointResponse]
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String]
    # @param deleted [Boolean]
    # @param data [CakemailApiClient::SubscriptionFormEndpointResponse]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DeleteSubscriptionFormEndpointResponse]
    def initialize(data:, object: OMIT, deleted: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @deleted = deleted if deleted != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "object": object, "deleted": deleted, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of
    #  DeleteSubscriptionFormEndpointResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DeleteSubscriptionFormEndpointResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      object = struct["object"]
      deleted = struct["deleted"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::SubscriptionFormEndpointResponse.from_json(json_object: data)
      end
      new(
        object: object,
        deleted: deleted,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of DeleteSubscriptionFormEndpointResponse to a JSON object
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
      obj.deleted&.is_a?(Boolean) != false || raise("Passed value for field obj.deleted is not the expected type, validation failed.")
      CakemailApiClient::SubscriptionFormEndpointResponse.validate_raw(obj: obj.data)
    end
  end
end
