# frozen_string_literal: true

require_relative "webhook"
require "ostruct"
require "json"

module CakemailApiClient
  class UnArchiveWebhookResponse
    # @return [String] Unique identifier for the webhook
    attr_reader :id
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :archived
    # @return [CakemailApiClient::Webhook] Unarchived webhook details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier for the webhook
    # @param object [String]
    # @param archived [Boolean]
    # @param data [CakemailApiClient::Webhook] Unarchived webhook details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UnArchiveWebhookResponse]
    def initialize(id:, data:, object: OMIT, archived: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @archived = archived if archived != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "archived": archived, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UnArchiveWebhookResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UnArchiveWebhookResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      object = struct["object"]
      archived = struct["archived"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::Webhook.from_json(json_object: data)
      end
      new(
        id: id,
        object: object,
        archived: archived,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of UnArchiveWebhookResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.archived&.is_a?(Boolean) != false || raise("Passed value for field obj.archived is not the expected type, validation failed.")
      CakemailApiClient::Webhook.validate_raw(obj: obj.data)
    end
  end
end
