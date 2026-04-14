# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class SuppressedEmailResponse
    # @return [String] Suppressed email address
    attr_reader :email
    # @return [String] Source of the suppression
    attr_reader :source
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email [String] Suppressed email address
    # @param source [String] Source of the suppression
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SuppressedEmailResponse]
    def initialize(email:, source: OMIT, additional_properties: nil)
      @email = email
      @source = source if source != OMIT
      @additional_properties = additional_properties
      @_field_set = { "email": email, "source": source }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SuppressedEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SuppressedEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      email = struct["email"]
      source = struct["source"]
      new(
        email: email,
        source: source,
        additional_properties: struct
      )
    end

    # Serialize an instance of SuppressedEmailResponse to a JSON object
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
      obj.source&.is_a?(String) != false || raise("Passed value for field obj.source is not the expected type, validation failed.")
    end
  end
end
