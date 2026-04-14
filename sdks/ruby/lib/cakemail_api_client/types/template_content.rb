# frozen_string_literal: true

require_relative "template_type_enum"
require "ostruct"
require "json"

module CakemailApiClient
  class TemplateContent
    # @return [CakemailApiClient::TemplateTypeEnum] Template content type (html, text, or bee)
    attr_reader :type
    # @return [String] Default email subject line for the template
    attr_reader :subject
    # @return [String] HTML content of the template
    attr_reader :html
    # @return [String] Plain text content of the template
    attr_reader :text
    # @return [Hash{String => Object}] JSON content of the template (BEE editor format)
    attr_reader :json
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param type [CakemailApiClient::TemplateTypeEnum] Template content type (html, text, or bee)
    # @param subject [String] Default email subject line for the template
    # @param html [String] HTML content of the template
    # @param text [String] Plain text content of the template
    # @param json [Hash{String => Object}] JSON content of the template (BEE editor format)
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TemplateContent]
    def initialize(type:, subject: OMIT, html: OMIT, text: OMIT, json: OMIT, additional_properties: nil)
      @type = type
      @subject = subject if subject != OMIT
      @html = html if html != OMIT
      @text = text if text != OMIT
      @json = json if json != OMIT
      @additional_properties = additional_properties
      @_field_set = { "type": type, "subject": subject, "html": html, "text": text, "json": json }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of TemplateContent
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TemplateContent]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      type = struct["type"]
      subject = struct["subject"]
      html = struct["html"]
      text = struct["text"]
      json = struct["json"]
      new(
        type: type,
        subject: subject,
        html: html,
        text: text,
        json: json,
        additional_properties: struct
      )
    end

    # Serialize an instance of TemplateContent to a JSON object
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
      obj.type.is_a?(CakemailApiClient::TemplateTypeEnum) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.subject&.is_a?(String) != false || raise("Passed value for field obj.subject is not the expected type, validation failed.")
      obj.html&.is_a?(String) != false || raise("Passed value for field obj.html is not the expected type, validation failed.")
      obj.text&.is_a?(String) != false || raise("Passed value for field obj.text is not the expected type, validation failed.")
      obj.json&.is_a?(Hash) != false || raise("Passed value for field obj.json is not the expected type, validation failed.")
    end
  end
end
