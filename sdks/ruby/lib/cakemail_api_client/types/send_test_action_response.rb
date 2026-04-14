# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class SendTestActionResponse
    # @return [String]
    attr_reader :id
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :sent
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String]
    # @param object [String]
    # @param sent [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SendTestActionResponse]
    def initialize(id:, object: OMIT, sent: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @sent = sent if sent != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "sent": sent }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SendTestActionResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SendTestActionResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      object = struct["object"]
      sent = struct["sent"]
      new(
        id: id,
        object: object,
        sent: sent,
        additional_properties: struct
      )
    end

    # Serialize an instance of SendTestActionResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.sent&.is_a?(Boolean) != false || raise("Passed value for field obj.sent is not the expected type, validation failed.")
    end
  end
end
