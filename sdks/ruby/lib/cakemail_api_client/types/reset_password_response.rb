# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ResetPasswordResponse
    # @return [String]
    attr_reader :email
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :reset_link_sent
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email [String]
    # @param object [String]
    # @param reset_link_sent [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ResetPasswordResponse]
    def initialize(email:, object: OMIT, reset_link_sent: OMIT, additional_properties: nil)
      @email = email
      @object = object if object != OMIT
      @reset_link_sent = reset_link_sent if reset_link_sent != OMIT
      @additional_properties = additional_properties
      @_field_set = { "email": email, "object": object, "reset_link_sent": reset_link_sent }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ResetPasswordResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ResetPasswordResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      email = struct["email"]
      object = struct["object"]
      reset_link_sent = struct["reset_link_sent"]
      new(
        email: email,
        object: object,
        reset_link_sent: reset_link_sent,
        additional_properties: struct
      )
    end

    # Serialize an instance of ResetPasswordResponse to a JSON object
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
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.reset_link_sent&.is_a?(Boolean) != false || raise("Passed value for field obj.reset_link_sent is not the expected type, validation failed.")
    end
  end
end
