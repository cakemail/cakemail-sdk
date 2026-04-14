# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class CancelCampaignResponse
    # @return [Integer]
    attr_reader :id
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :cancelled
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer]
    # @param object [String]
    # @param cancelled [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CancelCampaignResponse]
    def initialize(id:, object: OMIT, cancelled: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @cancelled = cancelled if cancelled != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "cancelled": cancelled }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CancelCampaignResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CancelCampaignResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      object = struct["object"]
      cancelled = struct["cancelled"]
      new(
        id: id,
        object: object,
        cancelled: cancelled,
        additional_properties: struct
      )
    end

    # Serialize an instance of CancelCampaignResponse to a JSON object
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
      obj.id.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.cancelled&.is_a?(Boolean) != false || raise("Passed value for field obj.cancelled is not the expected type, validation failed.")
    end
  end
end
