# frozen_string_literal: true

require_relative "template"
require_relative "encoding"
require_relative "template_custom_attributes"
require "ostruct"
require "json"

module CakemailApiClient
  class EmailContent
    # @return [String] Email subject line
    attr_reader :subject
    # @return [String] HTML body of the email
    attr_reader :html
    # @return [String] Plain text body of the email
    attr_reader :text
    # @return [CakemailApiClient::Template] Template to use for the email content
    attr_reader :template
    # @return [CakemailApiClient::Encoding] Character encoding for HTML or text content
    attr_reader :encoding
    # @return [Array<CakemailApiClient::TemplateCustomAttributes>] Custom attributes for template personalization
    attr_reader :custom_attributes
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param subject [String] Email subject line
    # @param html [String] HTML body of the email
    # @param text [String] Plain text body of the email
    # @param template [CakemailApiClient::Template] Template to use for the email content
    # @param encoding [CakemailApiClient::Encoding] Character encoding for HTML or text content
    # @param custom_attributes [Array<CakemailApiClient::TemplateCustomAttributes>] Custom attributes for template personalization
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailContent]
    def initialize(subject:, html: OMIT, text: OMIT, template: OMIT, encoding: OMIT, custom_attributes: OMIT,
                   additional_properties: nil)
      @subject = subject
      @html = html if html != OMIT
      @text = text if text != OMIT
      @template = template if template != OMIT
      @encoding = encoding if encoding != OMIT
      @custom_attributes = custom_attributes if custom_attributes != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "subject": subject,
        "html": html,
        "text": text,
        "template": template,
        "encoding": encoding,
        "custom_attributes": custom_attributes
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of EmailContent
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailContent]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      subject = struct["subject"]
      html = struct["html"]
      text = struct["text"]
      if parsed_json["template"].nil?
        template = nil
      else
        template = parsed_json["template"].to_json
        template = CakemailApiClient::Template.from_json(json_object: template)
      end
      encoding = struct["encoding"]
      custom_attributes = parsed_json["custom_attributes"]&.map do |v|
        v = v.to_json
        CakemailApiClient::TemplateCustomAttributes.from_json(json_object: v)
      end
      new(
        subject: subject,
        html: html,
        text: text,
        template: template,
        encoding: encoding,
        custom_attributes: custom_attributes,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailContent to a JSON object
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
      obj.subject.is_a?(String) != false || raise("Passed value for field obj.subject is not the expected type, validation failed.")
      obj.html&.is_a?(String) != false || raise("Passed value for field obj.html is not the expected type, validation failed.")
      obj.text&.is_a?(String) != false || raise("Passed value for field obj.text is not the expected type, validation failed.")
      obj.template.nil? || CakemailApiClient::Template.validate_raw(obj: obj.template)
      obj.encoding&.is_a?(CakemailApiClient::Encoding) != false || raise("Passed value for field obj.encoding is not the expected type, validation failed.")
      obj.custom_attributes&.is_a?(Array) != false || raise("Passed value for field obj.custom_attributes is not the expected type, validation failed.")
    end
  end
end
