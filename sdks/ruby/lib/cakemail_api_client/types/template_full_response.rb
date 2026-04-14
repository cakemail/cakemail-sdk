# frozen_string_literal: true

require_relative "template_sharing"
require_relative "template_content_response"
require "ostruct"
require "json"

module CakemailApiClient
  class TemplateFullResponse
    # @return [Integer] Unique identifier of the template
    attr_reader :id
    # @return [String] Name of the template
    attr_reader :name
    # @return [String] Description of the template
    attr_reader :description
    # @return [Integer] Creation timestamp as Unix epoch
    attr_reader :created_on
    # @return [Integer] Last update timestamp as Unix epoch
    attr_reader :updated_on
    # @return [Array<String>] Tags associated with the template
    attr_reader :tags
    # @return [Boolean] Whether the current user owns the template
    attr_reader :is_owner
    # @return [CakemailApiClient::TemplateSharing] Sharing configuration for the template
    attr_reader :sharing
    # @return [String] Thumbnail URL (deprecated)
    attr_reader :thumbnail
    # @return [String] URL to the template thumbnail image
    attr_reader :thumbnail_url
    # @return [CakemailApiClient::TemplateContentResponse] Template content
    attr_reader :content
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Unique identifier of the template
    # @param name [String] Name of the template
    # @param description [String] Description of the template
    # @param created_on [Integer] Creation timestamp as Unix epoch
    # @param updated_on [Integer] Last update timestamp as Unix epoch
    # @param tags [Array<String>] Tags associated with the template
    # @param is_owner [Boolean] Whether the current user owns the template
    # @param sharing [CakemailApiClient::TemplateSharing] Sharing configuration for the template
    # @param thumbnail [String] Thumbnail URL (deprecated)
    # @param thumbnail_url [String] URL to the template thumbnail image
    # @param content [CakemailApiClient::TemplateContentResponse] Template content
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TemplateFullResponse]
    def initialize(id:, name:, created_on:, updated_on:, content:, description: OMIT, tags: OMIT, is_owner: OMIT, sharing: OMIT,
                   thumbnail: OMIT, thumbnail_url: OMIT, additional_properties: nil)
      @id = id
      @name = name
      @description = description if description != OMIT
      @created_on = created_on
      @updated_on = updated_on
      @tags = tags if tags != OMIT
      @is_owner = is_owner if is_owner != OMIT
      @sharing = sharing if sharing != OMIT
      @thumbnail = thumbnail if thumbnail != OMIT
      @thumbnail_url = thumbnail_url if thumbnail_url != OMIT
      @content = content
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "description": description,
        "created_on": created_on,
        "updated_on": updated_on,
        "tags": tags,
        "is_owner": is_owner,
        "sharing": sharing,
        "thumbnail": thumbnail,
        "thumbnail_url": thumbnail_url,
        "content": content
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of TemplateFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TemplateFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      name = struct["name"]
      description = struct["description"]
      created_on = struct["created_on"]
      updated_on = struct["updated_on"]
      tags = struct["tags"]
      is_owner = struct["is_owner"]
      if parsed_json["sharing"].nil?
        sharing = nil
      else
        sharing = parsed_json["sharing"].to_json
        sharing = CakemailApiClient::TemplateSharing.from_json(json_object: sharing)
      end
      thumbnail = struct["thumbnail"]
      thumbnail_url = struct["thumbnail_url"]
      if parsed_json["content"].nil?
        content = nil
      else
        content = parsed_json["content"].to_json
        content = CakemailApiClient::TemplateContentResponse.from_json(json_object: content)
      end
      new(
        id: id,
        name: name,
        description: description,
        created_on: created_on,
        updated_on: updated_on,
        tags: tags,
        is_owner: is_owner,
        sharing: sharing,
        thumbnail: thumbnail,
        thumbnail_url: thumbnail_url,
        content: content,
        additional_properties: struct
      )
    end

    # Serialize an instance of TemplateFullResponse to a JSON object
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
      obj.is_owner&.is_a?(Boolean) != false || raise("Passed value for field obj.is_owner is not the expected type, validation failed.")
      obj.sharing.nil? || CakemailApiClient::TemplateSharing.validate_raw(obj: obj.sharing)
      obj.thumbnail&.is_a?(String) != false || raise("Passed value for field obj.thumbnail is not the expected type, validation failed.")
      obj.thumbnail_url&.is_a?(String) != false || raise("Passed value for field obj.thumbnail_url is not the expected type, validation failed.")
      CakemailApiClient::TemplateContentResponse.validate_raw(obj: obj.content)
    end
  end
end
