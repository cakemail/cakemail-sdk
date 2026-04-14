# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class AudienceResponse
    # @return [Integer] ID of the target list
    attr_reader :list_id
    # @return [String] List name
    attr_reader :name
    # @return [Integer] ID of the target segment
    attr_reader :segment_id
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param list_id [Integer] ID of the target list
    # @param name [String] List name
    # @param segment_id [Integer] ID of the target segment
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AudienceResponse]
    def initialize(list_id: OMIT, name: OMIT, segment_id: OMIT, additional_properties: nil)
      @list_id = list_id if list_id != OMIT
      @name = name if name != OMIT
      @segment_id = segment_id if segment_id != OMIT
      @additional_properties = additional_properties
      @_field_set = { "list_id": list_id, "name": name, "segment_id": segment_id }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of AudienceResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AudienceResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      list_id = struct["list_id"]
      name = struct["name"]
      segment_id = struct["segment_id"]
      new(
        list_id: list_id,
        name: name,
        segment_id: segment_id,
        additional_properties: struct
      )
    end

    # Serialize an instance of AudienceResponse to a JSON object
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
      obj.list_id&.is_a?(Integer) != false || raise("Passed value for field obj.list_id is not the expected type, validation failed.")
      obj.name&.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.segment_id&.is_a?(Integer) != false || raise("Passed value for field obj.segment_id is not the expected type, validation failed.")
    end
  end
end
