# frozen_string_literal: true

require_relative "contact_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class UnsubscribeContactResponse
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Subscription status of the contact
    attr_reader :subscribed
    # @return [CakemailApiClient::ContactFullResponse] Unsubscribed contact details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String] Object type
    # @param subscribed [Boolean] Subscription status of the contact
    # @param data [CakemailApiClient::ContactFullResponse] Unsubscribed contact details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UnsubscribeContactResponse]
    def initialize(data:, object: OMIT, subscribed: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @subscribed = subscribed if subscribed != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "object": object, "subscribed": subscribed, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UnsubscribeContactResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UnsubscribeContactResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      object = struct["object"]
      subscribed = struct["subscribed"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::ContactFullResponse.from_json(json_object: data)
      end
      new(
        object: object,
        subscribed: subscribed,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of UnsubscribeContactResponse to a JSON object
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
      obj.subscribed&.is_a?(Boolean) != false || raise("Passed value for field obj.subscribed is not the expected type, validation failed.")
      CakemailApiClient::ContactFullResponse.validate_raw(obj: obj.data)
    end
  end
end
