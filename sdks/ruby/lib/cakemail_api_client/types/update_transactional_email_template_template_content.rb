# frozen_string_literal: true

require_relative "content_type"
require "ostruct"
require "json"

module CakemailApiClient
  class UpdateTransactionalEmailTemplateTemplateContent
    # @return [CakemailApiClient::ContentType]
    attr_reader :type
    # @return [String]
    attr_reader :subject
    # @return [Hash{String => Object}]
    attr_reader :json
    # @return [String]
    attr_reader :html
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param type [CakemailApiClient::ContentType]
    # @param subject [String]
    # @param json [Hash{String => Object}]
    # @param html [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UpdateTransactionalEmailTemplateTemplateContent]
    def initialize(subject:, type: OMIT, json: OMIT, html: OMIT, additional_properties: nil)
      @type = type if type != OMIT
      @subject = subject
      @json = json if json != OMIT
      @html = html if html != OMIT
      @additional_properties = additional_properties
      @_field_set = { "type": type, "subject": subject, "json": json, "html": html }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of
    #  UpdateTransactionalEmailTemplateTemplateContent
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UpdateTransactionalEmailTemplateTemplateContent]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      type = struct["type"]
      subject = struct["subject"]
      json = struct["json"]
      html = struct["html"]
      new(
        type: type,
        subject: subject,
        json: json,
        html: html,
        additional_properties: struct
      )
    end

    # Serialize an instance of UpdateTransactionalEmailTemplateTemplateContent to a
    #  JSON object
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
      obj.type&.is_a?(CakemailApiClient::ContentType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.subject.is_a?(String) != false || raise("Passed value for field obj.subject is not the expected type, validation failed.")
      obj.json&.is_a?(Hash) != false || raise("Passed value for field obj.json is not the expected type, validation failed.")
      obj.html&.is_a?(String) != false || raise("Passed value for field obj.html is not the expected type, validation failed.")
    end
  end
end
