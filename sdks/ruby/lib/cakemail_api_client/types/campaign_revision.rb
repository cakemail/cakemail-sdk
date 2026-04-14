# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class CampaignRevision
    # @return [Integer]
    attr_reader :id
    # @return [String]
    attr_reader :date
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer]
    # @param date [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CampaignRevision]
    def initialize(id:, date:, additional_properties: nil)
      @id = id
      @date = date
      @additional_properties = additional_properties
      @_field_set = { "id": id, "date": date }
    end

    # Deserialize a JSON object to an instance of CampaignRevision
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CampaignRevision]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      date = struct["date"]
      new(
        id: id,
        date: date,
        additional_properties: struct
      )
    end

    # Serialize an instance of CampaignRevision to a JSON object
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
      obj.date.is_a?(String) != false || raise("Passed value for field obj.date is not the expected type, validation failed.")
    end
  end
end
