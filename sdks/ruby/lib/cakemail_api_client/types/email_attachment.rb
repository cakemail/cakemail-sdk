# frozen_string_literal: true

require_relative "attachment_type"
require "ostruct"
require "json"

module CakemailApiClient
  class EmailAttachment
    # @return [String] File name
    attr_reader :filename
    # @return [CakemailApiClient::AttachmentType] Content Type
    attr_reader :type
    # @return [String] Base64-encoded attachment content
    attr_reader :content
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param filename [String] File name
    # @param type [CakemailApiClient::AttachmentType] Content Type
    # @param content [String] Base64-encoded attachment content
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailAttachment]
    def initialize(filename:, type:, content:, additional_properties: nil)
      @filename = filename
      @type = type
      @content = content
      @additional_properties = additional_properties
      @_field_set = { "filename": filename, "type": type, "content": content }
    end

    # Deserialize a JSON object to an instance of EmailAttachment
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailAttachment]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      filename = struct["filename"]
      type = struct["type"]
      content = struct["content"]
      new(
        filename: filename,
        type: type,
        content: content,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailAttachment to a JSON object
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
      obj.filename.is_a?(String) != false || raise("Passed value for field obj.filename is not the expected type, validation failed.")
      obj.type.is_a?(CakemailApiClient::AttachmentType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.content.is_a?(String) != false || raise("Passed value for field obj.content is not the expected type, validation failed.")
    end
  end
end
