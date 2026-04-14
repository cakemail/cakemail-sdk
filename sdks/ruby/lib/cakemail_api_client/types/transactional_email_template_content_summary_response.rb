# frozen_string_literal: true

require_relative "content_type"
require "ostruct"
require "json"

module CakemailApiClient
  class TransactionalEmailTemplateContentSummaryResponse
    # @return [String]
    attr_reader :subject
    # @return [CakemailApiClient::ContentType]
    attr_reader :type
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param subject [String]
    # @param type [CakemailApiClient::ContentType]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TransactionalEmailTemplateContentSummaryResponse]
    def initialize(type:, subject: OMIT, additional_properties: nil)
      @subject = subject if subject != OMIT
      @type = type
      @additional_properties = additional_properties
      @_field_set = { "subject": subject, "type": type }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of
    #  TransactionalEmailTemplateContentSummaryResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TransactionalEmailTemplateContentSummaryResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      subject = struct["subject"]
      type = struct["type"]
      new(
        subject: subject,
        type: type,
        additional_properties: struct
      )
    end

    # Serialize an instance of TransactionalEmailTemplateContentSummaryResponse to a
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
      obj.subject&.is_a?(String) != false || raise("Passed value for field obj.subject is not the expected type, validation failed.")
      obj.type.is_a?(CakemailApiClient::ContentType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
    end
  end
end
