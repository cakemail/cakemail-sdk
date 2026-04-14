# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class UnlockWorkflowResponse
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :locked
    # @return [Integer]
    attr_reader :expires_in
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String]
    # @param locked [Boolean]
    # @param expires_in [Integer]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UnlockWorkflowResponse]
    def initialize(locked:, expires_in:, object: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @locked = locked
      @expires_in = expires_in
      @additional_properties = additional_properties
      @_field_set = { "object": object, "locked": locked, "expires_in": expires_in }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UnlockWorkflowResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UnlockWorkflowResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      object = struct["object"]
      locked = struct["locked"]
      expires_in = struct["expires_in"]
      new(
        object: object,
        locked: locked,
        expires_in: expires_in,
        additional_properties: struct
      )
    end

    # Serialize an instance of UnlockWorkflowResponse to a JSON object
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
      obj.locked.is_a?(Boolean) != false || raise("Passed value for field obj.locked is not the expected type, validation failed.")
      obj.expires_in.is_a?(Integer) != false || raise("Passed value for field obj.expires_in is not the expected type, validation failed.")
    end
  end
end
