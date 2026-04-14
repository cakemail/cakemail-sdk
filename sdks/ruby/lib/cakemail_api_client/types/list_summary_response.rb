# frozen_string_literal: true

require_relative "list_sender_response"
require "ostruct"
require "json"

module CakemailApiClient
  class ListSummaryResponse
    # @return [Integer] Unique list identifier
    attr_reader :id
    # @return [String] List name
    attr_reader :name
    # @return [String] List status: active, archived, or deleted
    attr_reader :status
    # @return [String] Default language for the list (e.g. en_US)
    attr_reader :language
    # @return [Integer] Creation timestamp (Unix epoch)
    attr_reader :created_on
    # @return [CakemailApiClient::ListSenderResponse] Default sender identity for campaigns
    attr_reader :default_sender
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Unique list identifier
    # @param name [String] List name
    # @param status [String] List status: active, archived, or deleted
    # @param language [String] Default language for the list (e.g. en_US)
    # @param created_on [Integer] Creation timestamp (Unix epoch)
    # @param default_sender [CakemailApiClient::ListSenderResponse] Default sender identity for campaigns
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ListSummaryResponse]
    def initialize(id:, name:, status:, language:, default_sender:, created_on: OMIT, additional_properties: nil)
      @id = id
      @name = name
      @status = status
      @language = language
      @created_on = created_on if created_on != OMIT
      @default_sender = default_sender
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "status": status,
        "language": language,
        "created_on": created_on,
        "default_sender": default_sender
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ListSummaryResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ListSummaryResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      name = struct["name"]
      status = struct["status"]
      language = struct["language"]
      created_on = struct["created_on"]
      if parsed_json["default_sender"].nil?
        default_sender = nil
      else
        default_sender = parsed_json["default_sender"].to_json
        default_sender = CakemailApiClient::ListSenderResponse.from_json(json_object: default_sender)
      end
      new(
        id: id,
        name: name,
        status: status,
        language: language,
        created_on: created_on,
        default_sender: default_sender,
        additional_properties: struct
      )
    end

    # Serialize an instance of ListSummaryResponse to a JSON object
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
      obj.status.is_a?(String) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.language.is_a?(String) != false || raise("Passed value for field obj.language is not the expected type, validation failed.")
      obj.created_on&.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      CakemailApiClient::ListSenderResponse.validate_raw(obj: obj.default_sender)
    end
  end
end
