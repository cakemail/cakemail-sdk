# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ResendAccountVerificationEmailResponse
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :verification_resent
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String]
    # @param verification_resent [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ResendAccountVerificationEmailResponse]
    def initialize(object: OMIT, verification_resent: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @verification_resent = verification_resent if verification_resent != OMIT
      @additional_properties = additional_properties
      @_field_set = { "object": object, "verification_resent": verification_resent }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of
    #  ResendAccountVerificationEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ResendAccountVerificationEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      object = struct["object"]
      verification_resent = struct["verification_resent"]
      new(
        object: object,
        verification_resent: verification_resent,
        additional_properties: struct
      )
    end

    # Serialize an instance of ResendAccountVerificationEmailResponse to a JSON object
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
      obj.verification_resent&.is_a?(Boolean) != false || raise("Passed value for field obj.verification_resent is not the expected type, validation failed.")
    end
  end
end
