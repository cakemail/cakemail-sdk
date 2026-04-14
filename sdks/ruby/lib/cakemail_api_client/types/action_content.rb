# frozen_string_literal: true

require_relative "content_type"
require_relative "encoding"
require_relative "template"
require "ostruct"
require "json"

module CakemailApiClient
  class ActionContent
    # @return [String] Email subject line
    attr_reader :subject
    # @return [String] HTML content of the email
    attr_reader :html
    # @return [String] Plain text content of the email
    attr_reader :text
    # @return [Hash{String => Object}] JSON content of the email (BEE editor format)
    attr_reader :json
    # @return [CakemailApiClient::ContentType] Content type of the email
    attr_reader :type
    # @return [CakemailApiClient::Encoding] Character encoding of the email content
    attr_reader :encoding
    # @return [CakemailApiClient::Template] Template to use for the campaign content
    attr_reader :template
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
    # @param type [CakemailApiClient::ContentType] Content type of the email
    # @param encoding [CakemailApiClient::Encoding] Character encoding of the email content
    # @param template [CakemailApiClient::Template] Template to use for the campaign content
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ActionContent]
    def initialize(subject: OMIT, html: OMIT, text: OMIT, json: OMIT, type: OMIT, encoding: OMIT, template: OMIT,
                   additional_properties: nil)
      @subject = subject if subject != OMIT
      @html = html if html != OMIT
      @text = text if text != OMIT
      @json = json if json != OMIT
      @type = type if type != OMIT
      @encoding = encoding if encoding != OMIT
      @template = template if template != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "subject": subject,
        "html": html,
        "text": text,
        "json": json,
        "type": type,
        "encoding": encoding,
        "template": template
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ActionContent
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ActionContent]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      subject = struct["subject"]
      html = struct["html"]
      text = struct["text"]
      json = struct["json"]
      type = struct["type"]
      encoding = struct["encoding"]
      if parsed_json["template"].nil?
        template = nil
      else
        template = parsed_json["template"].to_json
        template = CakemailApiClient::Template.from_json(json_object: template)
      end
      new(
        subject: subject,
        html: html,
        text: text,
        json: json,
        type: type,
        encoding: encoding,
        template: template,
        additional_properties: struct
      )
    end

    # Serialize an instance of ActionContent to a JSON object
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
      obj.template.nil? || CakemailApiClient::Template.validate_raw(obj: obj.template)
    end
  end
end
