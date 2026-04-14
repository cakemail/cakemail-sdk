# frozen_string_literal: true

require_relative "mfa_type"
require "ostruct"
require "json"

module CakemailApiClient
  class MfaResponse
    # @return [String] MFA method id
    attr_reader :id
    # @return [CakemailApiClient::MFA_TYPE] MFA type
    attr_reader :type
    # @return [String] MFA method description
    attr_reader :description
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] MFA method id
    # @param type [CakemailApiClient::MFA_TYPE] MFA type
    # @param description [String] MFA method description
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::MfaResponse]
    def initialize(id:, type:, description: OMIT, additional_properties: nil)
      @id = id
      @type = type
      @description = description if description != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "type": type, "description": description }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of MfaResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::MfaResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      type = struct["type"]
      description = struct["description"]
      new(
        id: id,
        type: type,
        description: description,
        additional_properties: struct
      )
    end

    # Serialize an instance of MfaResponse to a JSON object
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
      obj.type.is_a?(String) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
    end
  end
end
