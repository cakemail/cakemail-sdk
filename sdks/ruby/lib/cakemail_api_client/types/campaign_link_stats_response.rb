# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class CampaignLinkStatsResponse
    # @return [Integer] Link ID
    attr_reader :id
    # @return [String] The tracked URL
    attr_reader :link
    # @return [Integer] Number of unique clicks
    attr_reader :unique
    # @return [Integer] Total number of clicks
    attr_reader :total
    # @return [Float] Unique click rate percentage
    attr_reader :unique_rate
    # @return [Float] Total click rate percentage
    attr_reader :total_rate
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Link ID
    # @param link [String] The tracked URL
    # @param unique [Integer] Number of unique clicks
    # @param total [Integer] Total number of clicks
    # @param unique_rate [Float] Unique click rate percentage
    # @param total_rate [Float] Total click rate percentage
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CampaignLinkStatsResponse]
    def initialize(id:, link:, unique:, total:, unique_rate:, total_rate:, additional_properties: nil)
      @id = id
      @link = link
      @unique = unique
      @total = total
      @unique_rate = unique_rate
      @total_rate = total_rate
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "link": link,
        "unique": unique,
        "total": total,
        "unique_rate": unique_rate,
        "total_rate": total_rate
      }
    end

    # Deserialize a JSON object to an instance of CampaignLinkStatsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CampaignLinkStatsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      link = struct["link"]
      unique = struct["unique"]
      total = struct["total"]
      unique_rate = struct["unique_rate"]
      total_rate = struct["total_rate"]
      new(
        id: id,
        link: link,
        unique: unique,
        total: total,
        unique_rate: unique_rate,
        total_rate: total_rate,
        additional_properties: struct
      )
    end

    # Serialize an instance of CampaignLinkStatsResponse to a JSON object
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
      obj.link.is_a?(String) != false || raise("Passed value for field obj.link is not the expected type, validation failed.")
      obj.unique.is_a?(Integer) != false || raise("Passed value for field obj.unique is not the expected type, validation failed.")
      obj.total.is_a?(Integer) != false || raise("Passed value for field obj.total is not the expected type, validation failed.")
      obj.unique_rate.is_a?(Float) != false || raise("Passed value for field obj.unique_rate is not the expected type, validation failed.")
      obj.total_rate.is_a?(Float) != false || raise("Passed value for field obj.total_rate is not the expected type, validation failed.")
    end
  end
end
