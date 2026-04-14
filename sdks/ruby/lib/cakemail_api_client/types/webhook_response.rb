# frozen_string_literal: true

require_relative "signature_info"
require_relative "webhook"
require "ostruct"
require "json"

module CakemailApiClient
  class WebhookResponse
    # @return [String] Unique identifier for the webhook
    attr_reader :id
    # @return [CakemailApiClient::SignatureInfo] Webhook signature configuration
    attr_reader :signature
    # @return [CakemailApiClient::Webhook] Webhook details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier for the webhook
    # @param signature [CakemailApiClient::SignatureInfo] Webhook signature configuration
    # @param data [CakemailApiClient::Webhook] Webhook details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::WebhookResponse]
    def initialize(id:, signature:, data:, additional_properties: nil)
      @id = id
      @signature = signature
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "id": id, "signature": signature, "data": data }
    end

    # Deserialize a JSON object to an instance of WebhookResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::WebhookResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      if parsed_json["signature"].nil?
        signature = nil
      else
        signature = parsed_json["signature"].to_json
        signature = CakemailApiClient::SignatureInfo.from_json(json_object: signature)
      end
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::Webhook.from_json(json_object: data)
      end
      new(
        id: id,
        signature: signature,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of WebhookResponse to a JSON object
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
      obj.id.is_a?(String) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      CakemailApiClient::SignatureInfo.validate_raw(obj: obj.signature)
      CakemailApiClient::Webhook.validate_raw(obj: obj.data)
    end
  end
end
