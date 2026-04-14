# frozen_string_literal: true

require_relative "email_api_event_type"
require_relative "time"
require "ostruct"
require "json"

module CakemailApiClient
  class EmailApiLogResponse
    # @return [String] Log entry ID
    attr_reader :id
    # @return [CakemailApiClient::EmailApiEventType] Type of event
    attr_reader :type
    # @return [String] ID of the email
    attr_reader :email_id
    # @return [CakemailApiClient::Time] Time of the event
    attr_reader :time
    # @return [String] Recipient email address
    attr_reader :email
    # @return [String] Email subject line
    attr_reader :subject
    # @return [String] Email delivery provider
    attr_reader :provider
    # @return [Array<String>] Tags associated with the email
    attr_reader :tags
    # @return [String] Sender display name
    attr_reader :sender_name
    # @return [String] Sender email address
    attr_reader :sender_email
    # @return [Hash{String => Object}] Additional metadata for the event
    attr_reader :metadata
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Log entry ID
    # @param type [CakemailApiClient::EmailApiEventType] Type of event
    # @param email_id [String] ID of the email
    # @param time [CakemailApiClient::Time] Time of the event
    # @param email [String] Recipient email address
    # @param subject [String] Email subject line
    # @param provider [String] Email delivery provider
    # @param tags [Array<String>] Tags associated with the email
    # @param sender_name [String] Sender display name
    # @param sender_email [String] Sender email address
    # @param metadata [Hash{String => Object}] Additional metadata for the event
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailApiLogResponse]
    def initialize(id:, type:, email_id:, time:, email: OMIT, subject: OMIT, provider: OMIT, tags: OMIT,
                   sender_name: OMIT, sender_email: OMIT, metadata: OMIT, additional_properties: nil)
      @id = id
      @type = type
      @email_id = email_id
      @time = time
      @email = email if email != OMIT
      @subject = subject if subject != OMIT
      @provider = provider if provider != OMIT
      @tags = tags if tags != OMIT
      @sender_name = sender_name if sender_name != OMIT
      @sender_email = sender_email if sender_email != OMIT
      @metadata = metadata if metadata != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "type": type,
        "email_id": email_id,
        "time": time,
        "email": email,
        "subject": subject,
        "provider": provider,
        "tags": tags,
        "sender_name": sender_name,
        "sender_email": sender_email,
        "metadata": metadata
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of EmailApiLogResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailApiLogResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      type = struct["type"]
      email_id = struct["email_id"]
      if parsed_json["time"].nil?
        time = nil
      else
        time = parsed_json["time"].to_json
        time = CakemailApiClient::Time.from_json(json_object: time)
      end
      email = struct["email"]
      subject = struct["subject"]
      provider = struct["provider"]
      tags = struct["tags"]
      sender_name = struct["sender_name"]
      sender_email = struct["sender_email"]
      metadata = struct["metadata"]
      new(
        id: id,
        type: type,
        email_id: email_id,
        time: time,
        email: email,
        subject: subject,
        provider: provider,
        tags: tags,
        sender_name: sender_name,
        sender_email: sender_email,
        metadata: metadata,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailApiLogResponse to a JSON object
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
      obj.id.is_a?(String) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.type.is_a?(CakemailApiClient::EmailApiEventType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.email_id.is_a?(String) != false || raise("Passed value for field obj.email_id is not the expected type, validation failed.")
      CakemailApiClient::Time.validate_raw(obj: obj.time)
      obj.email&.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.subject&.is_a?(String) != false || raise("Passed value for field obj.subject is not the expected type, validation failed.")
      obj.provider&.is_a?(String) != false || raise("Passed value for field obj.provider is not the expected type, validation failed.")
      obj.tags&.is_a?(Array) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      obj.sender_name&.is_a?(String) != false || raise("Passed value for field obj.sender_name is not the expected type, validation failed.")
      obj.sender_email&.is_a?(String) != false || raise("Passed value for field obj.sender_email is not the expected type, validation failed.")
      obj.metadata&.is_a?(Hash) != false || raise("Passed value for field obj.metadata is not the expected type, validation failed.")
    end
  end
end
