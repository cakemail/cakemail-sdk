# frozen_string_literal: true

require_relative "sender_info"
require_relative "transactional_email_template_content_summary_response"
require "ostruct"
require "json"

module CakemailApiClient
  class TransactionalEmailTemplateSummaryResponse
    # @return [Integer]
    attr_reader :id
    # @return [String]
    attr_reader :name
    # @return [String]
    attr_reader :status
    # @return [Integer]
    attr_reader :created_on
    # @return [CakemailApiClient::SenderInfo]
    attr_reader :sender
    # @return [CakemailApiClient::TransactionalEmailTemplateContentSummaryResponse]
    attr_reader :content
    # @return [String]
    attr_reader :thumbnail_url
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer]
    # @param name [String]
    # @param status [String]
    # @param created_on [Integer]
    # @param sender [CakemailApiClient::SenderInfo]
    # @param content [CakemailApiClient::TransactionalEmailTemplateContentSummaryResponse]
    # @param thumbnail_url [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TransactionalEmailTemplateSummaryResponse]
    def initialize(id:, name:, status:, created_on:, sender:, content:, thumbnail_url:, additional_properties: nil)
      @id = id
      @name = name
      @status = status
      @created_on = created_on
      @sender = sender
      @content = content
      @thumbnail_url = thumbnail_url
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "status": status,
        "created_on": created_on,
        "sender": sender,
        "content": content,
        "thumbnail_url": thumbnail_url
      }
    end

    # Deserialize a JSON object to an instance of
    #  TransactionalEmailTemplateSummaryResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TransactionalEmailTemplateSummaryResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      name = struct["name"]
      status = struct["status"]
      created_on = struct["created_on"]
      if parsed_json["sender"].nil?
        sender = nil
      else
        sender = parsed_json["sender"].to_json
        sender = CakemailApiClient::SenderInfo.from_json(json_object: sender)
      end
      if parsed_json["content"].nil?
        content = nil
      else
        content = parsed_json["content"].to_json
        content = CakemailApiClient::TransactionalEmailTemplateContentSummaryResponse.from_json(json_object: content)
      end
      thumbnail_url = struct["thumbnail_url"]
      new(
        id: id,
        name: name,
        status: status,
        created_on: created_on,
        sender: sender,
        content: content,
        thumbnail_url: thumbnail_url,
        additional_properties: struct
      )
    end

    # Serialize an instance of TransactionalEmailTemplateSummaryResponse to a JSON
    #  object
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
      obj.created_on.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      CakemailApiClient::SenderInfo.validate_raw(obj: obj.sender)
      CakemailApiClient::TransactionalEmailTemplateContentSummaryResponse.validate_raw(obj: obj.content)
      obj.thumbnail_url.is_a?(String) != false || raise("Passed value for field obj.thumbnail_url is not the expected type, validation failed.")
    end
  end
end
