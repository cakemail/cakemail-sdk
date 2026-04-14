# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class LinkInfoFullResponse
    # @return [Integer] Identifier of the mailing containing this link
    attr_reader :mailing_id
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param mailing_id [Integer] Identifier of the mailing containing this link
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::LinkInfoFullResponse]
    def initialize(mailing_id:, additional_properties: nil)
      @mailing_id = mailing_id
      @additional_properties = additional_properties
      @_field_set = { "mailing_id": mailing_id }
    end

    # Deserialize a JSON object to an instance of LinkInfoFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::LinkInfoFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      mailing_id = struct["mailing_id"]
      new(mailing_id: mailing_id, additional_properties: struct)
    end

    # Serialize an instance of LinkInfoFullResponse to a JSON object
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
      obj.mailing_id.is_a?(Integer) != false || raise("Passed value for field obj.mailing_id is not the expected type, validation failed.")
    end
  end
end
