# frozen_string_literal: true

require_relative "list_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class PatchListResponse
    # @return [Integer]
    attr_reader :id
    # @return [Boolean]
    attr_reader :updated
    # @return [CakemailApiClient::ListFullResponse]
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer]
    # @param updated [Boolean]
    # @param data [CakemailApiClient::ListFullResponse]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::PatchListResponse]
    def initialize(id:, data:, updated: OMIT, additional_properties: nil)
      @id = id
      @updated = updated if updated != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "id": id, "updated": updated, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of PatchListResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::PatchListResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      updated = struct["updated"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::ListFullResponse.from_json(json_object: data)
      end
      new(
        id: id,
        updated: updated,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of PatchListResponse to a JSON object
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
      obj.id.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.updated&.is_a?(Boolean) != false || raise("Passed value for field obj.updated is not the expected type, validation failed.")
      CakemailApiClient::ListFullResponse.validate_raw(obj: obj.data)
    end
  end
end
