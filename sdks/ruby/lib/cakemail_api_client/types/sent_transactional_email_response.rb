# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class SentTransactionalEmailResponse
    # @return [Integer]
    attr_reader :contact_id
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param contact_id [Integer]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SentTransactionalEmailResponse]
    def initialize(contact_id:, additional_properties: nil)
      @contact_id = contact_id
      @additional_properties = additional_properties
      @_field_set = { "contact_id": contact_id }
    end

    # Deserialize a JSON object to an instance of SentTransactionalEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SentTransactionalEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      contact_id = struct["contact_id"]
      new(contact_id: contact_id, additional_properties: struct)
    end

    # Serialize an instance of SentTransactionalEmailResponse to a JSON object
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
      obj.contact_id.is_a?(Integer) != false || raise("Passed value for field obj.contact_id is not the expected type, validation failed.")
    end
  end
end
