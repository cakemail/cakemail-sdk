# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class CreateSuppressedEmailResponse
    # @return [String] Suppressed email address
    attr_reader :email
    # @return [Boolean] Whether the suppression was created
    attr_reader :created
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email [String] Suppressed email address
    # @param created [Boolean] Whether the suppression was created
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CreateSuppressedEmailResponse]
    def initialize(email:, created: OMIT, additional_properties: nil)
      @email = email
      @created = created if created != OMIT
      @additional_properties = additional_properties
      @_field_set = { "email": email, "created": created }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CreateSuppressedEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CreateSuppressedEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      email = struct["email"]
      created = struct["created"]
      new(
        email: email,
        created: created,
        additional_properties: struct
      )
    end

    # Serialize an instance of CreateSuppressedEmailResponse to a JSON object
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
      obj.created&.is_a?(Boolean) != false || raise("Passed value for field obj.created is not the expected type, validation failed.")
    end
  end
end
