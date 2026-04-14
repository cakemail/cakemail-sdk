# frozen_string_literal: true

require_relative "sender_and_name"
require_relative "custom_attribute"
require_relative "email_attachment"
require "ostruct"
require "json"

module CakemailApiClient
  class SendTransactionalEmailToContactId
    # @return [CakemailApiClient::SenderAndName]
    attr_reader :sender
    # @return [Array<CakemailApiClient::CustomAttribute>] List of temporary custom attributes, overriding the contact's custom attributes.
    #  Note: the custom attributes will not be saved to the contact's profile.
    attr_reader :custom_attributes
    # @return [Array<CakemailApiClient::EmailAttachment>]
    attr_reader :attachments
    # @return [Boolean]
    attr_reader :resubscribe
    # @return [Integer] Queue ID
    attr_reader :queue
    # @return [Integer]
    attr_reader :contact_id
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param sender [CakemailApiClient::SenderAndName]
    # @param custom_attributes [Array<CakemailApiClient::CustomAttribute>] List of temporary custom attributes, overriding the contact's custom attributes.
    #  Note: the custom attributes will not be saved to the contact's profile.
    # @param attachments [Array<CakemailApiClient::EmailAttachment>]
    # @param resubscribe [Boolean]
    # @param queue [Integer] Queue ID
    # @param contact_id [Integer]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SendTransactionalEmailToContactId]
    def initialize(contact_id:, sender: OMIT, custom_attributes: OMIT, attachments: OMIT, resubscribe: OMIT,
                   queue: OMIT, additional_properties: nil)
      @sender = sender if sender != OMIT
      @custom_attributes = custom_attributes if custom_attributes != OMIT
      @attachments = attachments if attachments != OMIT
      @resubscribe = resubscribe if resubscribe != OMIT
      @queue = queue if queue != OMIT
      @contact_id = contact_id
      @additional_properties = additional_properties
      @_field_set = {
        "sender": sender,
        "custom_attributes": custom_attributes,
        "attachments": attachments,
        "resubscribe": resubscribe,
        "queue": queue,
        "contact_id": contact_id
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SendTransactionalEmailToContactId
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SendTransactionalEmailToContactId]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      if parsed_json["sender"].nil?
        sender = nil
      else
        sender = parsed_json["sender"].to_json
        sender = CakemailApiClient::SenderAndName.from_json(json_object: sender)
      end
      custom_attributes = parsed_json["custom_attributes"]&.map do |v|
        v = v.to_json
        CakemailApiClient::CustomAttribute.from_json(json_object: v)
      end
      attachments = parsed_json["attachments"]&.map do |v|
        v = v.to_json
        CakemailApiClient::EmailAttachment.from_json(json_object: v)
      end
      resubscribe = struct["resubscribe"]
      queue = struct["queue"]
      contact_id = struct["contact_id"]
      new(
        sender: sender,
        custom_attributes: custom_attributes,
        attachments: attachments,
        resubscribe: resubscribe,
        queue: queue,
        contact_id: contact_id,
        additional_properties: struct
      )
    end

    # Serialize an instance of SendTransactionalEmailToContactId to a JSON object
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
      obj.sender.nil? || CakemailApiClient::SenderAndName.validate_raw(obj: obj.sender)
      obj.custom_attributes&.is_a?(Array) != false || raise("Passed value for field obj.custom_attributes is not the expected type, validation failed.")
      obj.attachments&.is_a?(Array) != false || raise("Passed value for field obj.attachments is not the expected type, validation failed.")
      obj.resubscribe&.is_a?(Boolean) != false || raise("Passed value for field obj.resubscribe is not the expected type, validation failed.")
      obj.queue&.is_a?(Integer) != false || raise("Passed value for field obj.queue is not the expected type, validation failed.")
      obj.contact_id.is_a?(Integer) != false || raise("Passed value for field obj.contact_id is not the expected type, validation failed.")
    end
  end
end
