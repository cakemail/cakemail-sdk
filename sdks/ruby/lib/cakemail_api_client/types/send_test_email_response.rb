# frozen_string_literal: true

require_relative "test_email_type"
require "ostruct"
require "json"

module CakemailApiClient
  class SendTestEmailResponse
    # @return [String] Recipient email address
    attr_reader :email
    # @return [CakemailApiClient::TestEmailType] Type of test email sent
    attr_reader :type
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the test email was sent
    attr_reader :sent
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email [String] Recipient email address
    # @param type [CakemailApiClient::TestEmailType] Type of test email sent
    # @param object [String] Object type
    # @param sent [Boolean] Whether the test email was sent
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SendTestEmailResponse]
    def initialize(email:, type:, object: OMIT, sent: OMIT, additional_properties: nil)
      @email = email
      @type = type
      @object = object if object != OMIT
      @sent = sent if sent != OMIT
      @additional_properties = additional_properties
      @_field_set = { "email": email, "type": type, "object": object, "sent": sent }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SendTestEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SendTestEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      email = struct["email"]
      type = struct["type"]
      object = struct["object"]
      sent = struct["sent"]
      new(
        email: email,
        type: type,
        object: object,
        sent: sent,
        additional_properties: struct
      )
    end

    # Serialize an instance of SendTestEmailResponse to a JSON object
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
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.type.is_a?(CakemailApiClient::TestEmailType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.sent&.is_a?(Boolean) != false || raise("Passed value for field obj.sent is not the expected type, validation failed.")
    end
  end
end
