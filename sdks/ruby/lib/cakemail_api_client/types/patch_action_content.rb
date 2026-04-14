# frozen_string_literal: true

require_relative "content_type"
require_relative "encoding"
require "ostruct"
require "json"

module CakemailApiClient
  class PatchActionContent
    # @return [String] Email subject line
    attr_reader :subject
    # @return [String] HTML content of the email
    attr_reader :html
    # @return [String] Plain text content of the email
    attr_reader :text
    # @return [Hash{String => Object}] JSON content of the email (BEE editor format)
    attr_reader :json
    # @return [CakemailApiClient::ContentType]
    attr_reader :type
    # @return [CakemailApiClient::Encoding]
    attr_reader :encoding
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param subject [String] Email subject line
    # @param html [String] HTML content of the email
    # @param text [String] Plain text content of the email
    # @param json [Hash{String => Object}] JSON content of the email (BEE editor format)
    # @param type [CakemailApiClient::ContentType]
    # @param encoding [CakemailApiClient::Encoding]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::PatchActionContent]
    def initialize(subject: OMIT, html: OMIT, text: OMIT, json: OMIT, type: OMIT, encoding: OMIT,
                   additional_properties: nil)
      @subject = subject if subject != OMIT
      @html = html if html != OMIT
      @text = text if text != OMIT
      @json = json if json != OMIT
      @type = type if type != OMIT
      @encoding = encoding if encoding != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "subject": subject,
        "html": html,
        "text": text,
        "json": json,
        "type": type,
        "encoding": encoding
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of PatchActionContent
    #
    # @param json_object [String]
    # @return [CakemailApiClient::PatchActionContent]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      subject = struct["subject"]
      html = struct["html"]
      text = struct["text"]
      json = struct["json"]
      type = struct["type"]
      encoding = struct["encoding"]
      new(
        subject: subject,
        html: html,
        text: text,
        json: json,
        type: type,
        encoding: encoding,
        additional_properties: struct
      )
    end

    # Serialize an instance of PatchActionContent to a JSON object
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
      obj.subject&.is_a?(String) != false || raise("Passed value for field obj.subject is not the expected type, validation failed.")
      obj.html&.is_a?(String) != false || raise("Passed value for field obj.html is not the expected type, validation failed.")
      obj.text&.is_a?(String) != false || raise("Passed value for field obj.text is not the expected type, validation failed.")
      obj.json&.is_a?(Hash) != false || raise("Passed value for field obj.json is not the expected type, validation failed.")
      obj.type&.is_a?(CakemailApiClient::ContentType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.encoding&.is_a?(CakemailApiClient::Encoding) != false || raise("Passed value for field obj.encoding is not the expected type, validation failed.")
    end
  end
end
