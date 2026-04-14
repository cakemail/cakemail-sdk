# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class CampaignBlueprintSummaryResponse
    # @return [Integer] Unique identifier of the blueprint
    attr_reader :id
    # @return [String] Name of the blueprint
    attr_reader :name
    # @return [String] Description of the blueprint
    attr_reader :description
    # @return [Integer] Creation timestamp as Unix epoch
    attr_reader :created_on
    # @return [Integer] Last update timestamp as Unix epoch
    attr_reader :updated_on
    # @return [Array<String>] Tags associated with the blueprint
    attr_reader :tags
    # @return [String] Thumbnail URL (deprecated)
    attr_reader :thumbnail
    # @return [String] URL to the blueprint thumbnail image
    attr_reader :thumbnail_url
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Unique identifier of the blueprint
    # @param name [String] Name of the blueprint
    # @param description [String] Description of the blueprint
    # @param created_on [Integer] Creation timestamp as Unix epoch
    # @param updated_on [Integer] Last update timestamp as Unix epoch
    # @param tags [Array<String>] Tags associated with the blueprint
    # @param thumbnail [String] Thumbnail URL (deprecated)
    # @param thumbnail_url [String] URL to the blueprint thumbnail image
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CampaignBlueprintSummaryResponse]
    def initialize(id:, name:, created_on:, updated_on:, description: OMIT, tags: OMIT, thumbnail: OMIT,
                   thumbnail_url: OMIT, additional_properties: nil)
      @id = id
      @name = name
      @description = description if description != OMIT
      @created_on = created_on
      @updated_on = updated_on
      @tags = tags if tags != OMIT
      @thumbnail = thumbnail if thumbnail != OMIT
      @thumbnail_url = thumbnail_url if thumbnail_url != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "description": description,
        "created_on": created_on,
        "updated_on": updated_on,
        "tags": tags,
        "thumbnail": thumbnail,
        "thumbnail_url": thumbnail_url
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CampaignBlueprintSummaryResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CampaignBlueprintSummaryResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      name = struct["name"]
      description = struct["description"]
      created_on = struct["created_on"]
      updated_on = struct["updated_on"]
      tags = struct["tags"]
      thumbnail = struct["thumbnail"]
      thumbnail_url = struct["thumbnail_url"]
      new(
        id: id,
        name: name,
        description: description,
        created_on: created_on,
        updated_on: updated_on,
        tags: tags,
        thumbnail: thumbnail,
        thumbnail_url: thumbnail_url,
        additional_properties: struct
      )
    end

    # Serialize an instance of CampaignBlueprintSummaryResponse to a JSON object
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
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
      obj.created_on.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.updated_on.is_a?(Integer) != false || raise("Passed value for field obj.updated_on is not the expected type, validation failed.")
      obj.tags&.is_a?(Array) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      obj.thumbnail&.is_a?(String) != false || raise("Passed value for field obj.thumbnail is not the expected type, validation failed.")
      obj.thumbnail_url&.is_a?(String) != false || raise("Passed value for field obj.thumbnail_url is not the expected type, validation failed.")
    end
  end
end
