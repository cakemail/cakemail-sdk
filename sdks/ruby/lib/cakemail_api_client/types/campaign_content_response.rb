# frozen_string_literal: true

require_relative "content_type_response"
require_relative "encoding_response"
require "ostruct"
require "json"

module CakemailApiClient
  class CampaignContentResponse
    # @return [String] Email subject line
    attr_reader :subject
    # @return [String] HTML content of the email
    attr_reader :html
    # @return [String] Plain text content of the email
    attr_reader :text
    # @return [Hash{String => Object}] JSON representation of the email content
    attr_reader :json
    # @return [CakemailApiClient::ContentTypeResponse] Content type (HTML, text, or both)
    attr_reader :type
    # @return [String] Content hash for change detection
    attr_reader :hash
    # @return [Integer] Last content update timestamp (Unix epoch)
    attr_reader :last_updated_on
    # @return [CakemailApiClient::EncodingResponse] Character encoding of the content
    attr_reader :encoding
    # @return [Boolean] Whether the default unsubscribe link is included
    attr_reader :default_unsubscribe_link
    # @return [Boolean] Whether the social sharing bar is included
    attr_reader :social_bar
    # @return [String] Email footer content
    attr_reader :footer
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param subject [String] Email subject line
    # @param html [String] HTML content of the email
    # @param text [String] Plain text content of the email
    # @param json [Hash{String => Object}] JSON representation of the email content
    # @param type [CakemailApiClient::ContentTypeResponse] Content type (HTML, text, or both)
    # @param hash [String] Content hash for change detection
    # @param last_updated_on [Integer] Last content update timestamp (Unix epoch)
    # @param encoding [CakemailApiClient::EncodingResponse] Character encoding of the content
    # @param default_unsubscribe_link [Boolean] Whether the default unsubscribe link is included
    # @param social_bar [Boolean] Whether the social sharing bar is included
    # @param footer [String] Email footer content
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CampaignContentResponse]
    def initialize(subject: OMIT, html: OMIT, text: OMIT, json: OMIT, type: OMIT, hash: OMIT, last_updated_on: OMIT,
                   encoding: OMIT, default_unsubscribe_link: OMIT, social_bar: OMIT, footer: OMIT, additional_properties: nil)
      @subject = subject if subject != OMIT
      @html = html if html != OMIT
      @text = text if text != OMIT
      @json = json if json != OMIT
      @type = type if type != OMIT
      @hash = hash if hash != OMIT
      @last_updated_on = last_updated_on if last_updated_on != OMIT
      @encoding = encoding if encoding != OMIT
      @default_unsubscribe_link = default_unsubscribe_link if default_unsubscribe_link != OMIT
      @social_bar = social_bar if social_bar != OMIT
      @footer = footer if footer != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "subject": subject,
        "html": html,
        "text": text,
        "json": json,
        "type": type,
        "hash": hash,
        "last_updated_on": last_updated_on,
        "encoding": encoding,
        "default_unsubscribe_link": default_unsubscribe_link,
        "social_bar": social_bar,
        "footer": footer
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CampaignContentResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CampaignContentResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      subject = struct["subject"]
      html = struct["html"]
      text = struct["text"]
      json = struct["json"]
      type = struct["type"]
      hash = struct["hash"]
      last_updated_on = struct["last_updated_on"]
      encoding = struct["encoding"]
      default_unsubscribe_link = struct["default_unsubscribe_link"]
      social_bar = struct["social_bar"]
      footer = struct["footer"]
      new(
        subject: subject,
        html: html,
        text: text,
        json: json,
        type: type,
        hash: hash,
        last_updated_on: last_updated_on,
        encoding: encoding,
        default_unsubscribe_link: default_unsubscribe_link,
        social_bar: social_bar,
        footer: footer,
        additional_properties: struct
      )
    end

    # Serialize an instance of CampaignContentResponse to a JSON object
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
      obj.type&.is_a?(CakemailApiClient::ContentTypeResponse) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.hash&.is_a?(String) != false || raise("Passed value for field obj.hash is not the expected type, validation failed.")
      obj.last_updated_on&.is_a?(Integer) != false || raise("Passed value for field obj.last_updated_on is not the expected type, validation failed.")
      obj.encoding&.is_a?(CakemailApiClient::EncodingResponse) != false || raise("Passed value for field obj.encoding is not the expected type, validation failed.")
      obj.default_unsubscribe_link&.is_a?(Boolean) != false || raise("Passed value for field obj.default_unsubscribe_link is not the expected type, validation failed.")
      obj.social_bar&.is_a?(Boolean) != false || raise("Passed value for field obj.social_bar is not the expected type, validation failed.")
      obj.footer&.is_a?(String) != false || raise("Passed value for field obj.footer is not the expected type, validation failed.")
    end
  end
end
