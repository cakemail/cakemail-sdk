# frozen_string_literal: true

require_relative "custom_attribute_resp"
require_relative "submit_email_type"
require "ostruct"
require "json"

module CakemailApiClient
  class EmailContentResponse
    # @return [String] Email subject line
    attr_reader :subject
    # @return [Integer] ID of the template used for the email
    attr_reader :template_id
    # @return [Array<CakemailApiClient::CustomAttributeResp>] Custom attributes for merge tags
    attr_reader :custom_attributes
    # @return [CakemailApiClient::SubmitEmailType] Content type of the email
    attr_reader :type
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param subject [String] Email subject line
    # @param template_id [Integer] ID of the template used for the email
    # @param custom_attributes [Array<CakemailApiClient::CustomAttributeResp>] Custom attributes for merge tags
    # @param type [CakemailApiClient::SubmitEmailType] Content type of the email
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailContentResponse]
    def initialize(subject: OMIT, template_id: OMIT, custom_attributes: OMIT, type: OMIT, additional_properties: nil)
      @subject = subject if subject != OMIT
      @template_id = template_id if template_id != OMIT
      @custom_attributes = custom_attributes if custom_attributes != OMIT
      @type = type if type != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "subject": subject,
        "template_id": template_id,
        "custom_attributes": custom_attributes,
        "type": type
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of EmailContentResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailContentResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      subject = struct["subject"]
      template_id = struct["template_id"]
      custom_attributes = parsed_json["custom_attributes"]&.map do |v|
        v = v.to_json
        CakemailApiClient::CustomAttributeResp.from_json(json_object: v)
      end
      type = struct["type"]
      new(
        subject: subject,
        template_id: template_id,
        custom_attributes: custom_attributes,
        type: type,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailContentResponse to a JSON object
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
      obj.template_id&.is_a?(Integer) != false || raise("Passed value for field obj.template_id is not the expected type, validation failed.")
      obj.custom_attributes&.is_a?(Array) != false || raise("Passed value for field obj.custom_attributes is not the expected type, validation failed.")
      obj.type&.is_a?(CakemailApiClient::SubmitEmailType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
    end
  end
end
