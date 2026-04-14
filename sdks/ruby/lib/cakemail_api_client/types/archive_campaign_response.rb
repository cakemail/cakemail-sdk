# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ArchiveCampaignResponse
    # @return [Integer]
    attr_reader :id
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :archived
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer]
    # @param object [String]
    # @param archived [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ArchiveCampaignResponse]
    def initialize(id:, object: OMIT, archived: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @archived = archived if archived != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "archived": archived }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ArchiveCampaignResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ArchiveCampaignResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      object = struct["object"]
      archived = struct["archived"]
      new(
        id: id,
        object: object,
        archived: archived,
        additional_properties: struct
      )
    end

    # Serialize an instance of ArchiveCampaignResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.archived&.is_a?(Boolean) != false || raise("Passed value for field obj.archived is not the expected type, validation failed.")
    end
  end
end
