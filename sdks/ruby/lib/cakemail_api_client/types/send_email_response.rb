# frozen_string_literal: true

require_relative "transactional_email_response"
require "ostruct"
require "json"

module CakemailApiClient
  class SendEmailResponse
    # @return [String] Recipient email address
    attr_reader :email
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the email was sent
    attr_reader :sent
    # @return [CakemailApiClient::TransactionalEmailResponse] Sent email details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email [String] Recipient email address
    # @param object [String] Object type
    # @param sent [Boolean] Whether the email was sent
    # @param data [CakemailApiClient::TransactionalEmailResponse] Sent email details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SendEmailResponse]
    def initialize(email:, data:, object: OMIT, sent: OMIT, additional_properties: nil)
      @email = email
      @object = object if object != OMIT
      @sent = sent if sent != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "email": email, "object": object, "sent": sent, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SendEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SendEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      email = struct["email"]
      object = struct["object"]
      sent = struct["sent"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::TransactionalEmailResponse.from_json(json_object: data)
      end
      new(
        email: email,
        object: object,
        sent: sent,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of SendEmailResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.sent&.is_a?(Boolean) != false || raise("Passed value for field obj.sent is not the expected type, validation failed.")
      CakemailApiClient::TransactionalEmailResponse.validate_raw(obj: obj.data)
    end
  end
end
