# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ResendUserVerificationEmailResponse
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :confirmation_resent
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String]
    # @param confirmation_resent [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ResendUserVerificationEmailResponse]
    def initialize(object: OMIT, confirmation_resent: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @confirmation_resent = confirmation_resent if confirmation_resent != OMIT
      @additional_properties = additional_properties
      @_field_set = { "object": object, "confirmation_resent": confirmation_resent }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ResendUserVerificationEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ResendUserVerificationEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      object = struct["object"]
      confirmation_resent = struct["confirmation_resent"]
      new(
        object: object,
        confirmation_resent: confirmation_resent,
        additional_properties: struct
      )
    end

    # Serialize an instance of ResendUserVerificationEmailResponse to a JSON object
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
      obj.confirmation_resent&.is_a?(Boolean) != false || raise("Passed value for field obj.confirmation_resent is not the expected type, validation failed.")
    end
  end
end
