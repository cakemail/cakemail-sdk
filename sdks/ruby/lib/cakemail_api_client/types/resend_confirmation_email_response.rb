# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ResendConfirmationEmailResponse
    # @return [String] Unique identifier of the sender
    attr_reader :id
    # @return [Boolean] Whether the confirmation email was resent
    attr_reader :resent
    # @return [String] Object type
    attr_reader :object
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier of the sender
    # @param resent [Boolean] Whether the confirmation email was resent
    # @param object [String] Object type
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ResendConfirmationEmailResponse]
    def initialize(id:, resent: OMIT, object: OMIT, additional_properties: nil)
      @id = id
      @resent = resent if resent != OMIT
      @object = object if object != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "resent": resent, "object": object }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ResendConfirmationEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ResendConfirmationEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      resent = struct["resent"]
      object = struct["object"]
      new(
        id: id,
        resent: resent,
        object: object,
        additional_properties: struct
      )
    end

    # Serialize an instance of ResendConfirmationEmailResponse to a JSON object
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
      obj.resent&.is_a?(Boolean) != false || raise("Passed value for field obj.resent is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
    end
  end
end
