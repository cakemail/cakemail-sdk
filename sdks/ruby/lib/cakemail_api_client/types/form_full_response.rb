# frozen_string_literal: true

require_relative "form_status"
require_relative "form_content_response"
require_relative "languages"
require_relative "form_urls_response"
require_relative "form_redirections_response"
require "ostruct"
require "json"

module CakemailApiClient
  class FormFullResponse
    # @return [String] Unique identifier for the form
    attr_reader :id
    # @return [String] Name of the form
    attr_reader :name
    # @return [CakemailApiClient::FormStatus] Current status of the form
    attr_reader :status
    # @return [CakemailApiClient::FormContentResponse] HTML content of the form
    attr_reader :content
    # @return [CakemailApiClient::Languages] Language of the form
    attr_reader :language
    # @return [Integer] Unix timestamp when the form was created
    attr_reader :created_on
    # @return [Integer] Unix timestamp when the form was last updated
    attr_reader :last_updated_on
    # @return [CakemailApiClient::FormUrlsResponse] URLs for the form
    attr_reader :url
    # @return [String]
    attr_reader :thumbnail
    # @return [String] URL of the form thumbnail image
    attr_reader :thumbnail_url
    # @return [CakemailApiClient::FormRedirectionsResponse] Redirect URLs after form actions
    attr_reader :redirections
    # @return [Integer] ID of the contact list linked to the form
    attr_reader :list_id
    # @return [Boolean] Whether double opt-in is enabled
    attr_reader :double_opt_in
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier for the form
    # @param name [String] Name of the form
    # @param status [CakemailApiClient::FormStatus] Current status of the form
    # @param content [CakemailApiClient::FormContentResponse] HTML content of the form
    # @param language [CakemailApiClient::Languages] Language of the form
    # @param created_on [Integer] Unix timestamp when the form was created
    # @param last_updated_on [Integer] Unix timestamp when the form was last updated
    # @param url [CakemailApiClient::FormUrlsResponse] URLs for the form
    # @param thumbnail [String]
    # @param thumbnail_url [String] URL of the form thumbnail image
    # @param redirections [CakemailApiClient::FormRedirectionsResponse] Redirect URLs after form actions
    # @param list_id [Integer] ID of the contact list linked to the form
    # @param double_opt_in [Boolean] Whether double opt-in is enabled
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::FormFullResponse]
    def initialize(id:, name:, status:, content:, language:, url:, redirections:, created_on: OMIT, last_updated_on: OMIT,
                   thumbnail: OMIT, thumbnail_url: OMIT, list_id: OMIT, double_opt_in: OMIT, additional_properties: nil)
      @id = id
      @name = name
      @status = status
      @content = content
      @language = language
      @created_on = created_on if created_on != OMIT
      @last_updated_on = last_updated_on if last_updated_on != OMIT
      @url = url
      @thumbnail = thumbnail if thumbnail != OMIT
      @thumbnail_url = thumbnail_url if thumbnail_url != OMIT
      @redirections = redirections
      @list_id = list_id if list_id != OMIT
      @double_opt_in = double_opt_in if double_opt_in != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "status": status,
        "content": content,
        "language": language,
        "created_on": created_on,
        "last_updated_on": last_updated_on,
        "url": url,
        "thumbnail": thumbnail,
        "thumbnail_url": thumbnail_url,
        "redirections": redirections,
        "list_id": list_id,
        "double_opt_in": double_opt_in
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of FormFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::FormFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      name = struct["name"]
      status = struct["status"]
      if parsed_json["content"].nil?
        content = nil
      else
        content = parsed_json["content"].to_json
        content = CakemailApiClient::FormContentResponse.from_json(json_object: content)
      end
      language = struct["language"]
      created_on = struct["created_on"]
      last_updated_on = struct["last_updated_on"]
      if parsed_json["url"].nil?
        url = nil
      else
        url = parsed_json["url"].to_json
        url = CakemailApiClient::FormUrlsResponse.from_json(json_object: url)
      end
      thumbnail = struct["thumbnail"]
      thumbnail_url = struct["thumbnail_url"]
      if parsed_json["redirections"].nil?
        redirections = nil
      else
        redirections = parsed_json["redirections"].to_json
        redirections = CakemailApiClient::FormRedirectionsResponse.from_json(json_object: redirections)
      end
      list_id = struct["list_id"]
      double_opt_in = struct["double_opt_in"]
      new(
        id: id,
        name: name,
        status: status,
        content: content,
        language: language,
        created_on: created_on,
        last_updated_on: last_updated_on,
        url: url,
        thumbnail: thumbnail,
        thumbnail_url: thumbnail_url,
        redirections: redirections,
        list_id: list_id,
        double_opt_in: double_opt_in,
        additional_properties: struct
      )
    end

    # Serialize an instance of FormFullResponse to a JSON object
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
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.status.is_a?(CakemailApiClient::FormStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      CakemailApiClient::FormContentResponse.validate_raw(obj: obj.content)
      obj.language.is_a?(CakemailApiClient::Languages) != false || raise("Passed value for field obj.language is not the expected type, validation failed.")
      obj.created_on&.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.last_updated_on&.is_a?(Integer) != false || raise("Passed value for field obj.last_updated_on is not the expected type, validation failed.")
      CakemailApiClient::FormUrlsResponse.validate_raw(obj: obj.url)
      obj.thumbnail&.is_a?(String) != false || raise("Passed value for field obj.thumbnail is not the expected type, validation failed.")
      obj.thumbnail_url&.is_a?(String) != false || raise("Passed value for field obj.thumbnail_url is not the expected type, validation failed.")
      CakemailApiClient::FormRedirectionsResponse.validate_raw(obj: obj.redirections)
      obj.list_id&.is_a?(Integer) != false || raise("Passed value for field obj.list_id is not the expected type, validation failed.")
      obj.double_opt_in&.is_a?(Boolean) != false || raise("Passed value for field obj.double_opt_in is not the expected type, validation failed.")
    end
  end
end
