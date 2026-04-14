# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ResetPasswordConfirmResponse
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :password_reset
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String]
    # @param password_reset [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ResetPasswordConfirmResponse]
    def initialize(object: OMIT, password_reset: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @password_reset = password_reset if password_reset != OMIT
      @additional_properties = additional_properties
      @_field_set = { "object": object, "password_reset": password_reset }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ResetPasswordConfirmResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ResetPasswordConfirmResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      object = struct["object"]
      password_reset = struct["password_reset"]
      new(
        object: object,
        password_reset: password_reset,
        additional_properties: struct
      )
    end

    # Serialize an instance of ResetPasswordConfirmResponse to a JSON object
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
      obj.password_reset&.is_a?(Boolean) != false || raise("Passed value for field obj.password_reset is not the expected type, validation failed.")
    end
  end
end
