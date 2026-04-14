# frozen_string_literal: true

require_relative "event_type_response"
require_relative "user_info"
require_relative "additional_email_header"
require "ostruct"
require "json"

module CakemailApiClient
  class EmailLogResponse
    # @return [CakemailApiClient::EventTypeResponse] Type of event
    attr_reader :type
    # @return [Integer] Unix timestamp of the event
    attr_reader :timestamp
    # @return [String] Recipient email address
    attr_reader :email
    # @return [Integer] ID of the email
    attr_reader :email_id
    # @return [Integer] ID of the contact list
    attr_reader :group_id
    # @return [CakemailApiClient::UserInfo] User agent details
    attr_reader :user_agent
    # @return [String] URL that was clicked
    attr_reader :clickthru_url
    # @return [String] Delivery status notification message
    attr_reader :dsn_message
    # @return [String] Sender display name
    attr_reader :sender_name
    # @return [String] Sender email address
    attr_reader :sender_email
    # @return [String] Source IP address
    attr_reader :source_ip
    # @return [String] Envelope sender address
    attr_reader :envelope_from
    # @return [Array<CakemailApiClient::AdditionalEmailHeader>] Additional email headers
    attr_reader :additional_headers
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param type [CakemailApiClient::EventTypeResponse] Type of event
    # @param timestamp [Integer] Unix timestamp of the event
    # @param email [String] Recipient email address
    # @param email_id [Integer] ID of the email
    # @param group_id [Integer] ID of the contact list
    # @param user_agent [CakemailApiClient::UserInfo] User agent details
    # @param clickthru_url [String] URL that was clicked
    # @param dsn_message [String] Delivery status notification message
    # @param sender_name [String] Sender display name
    # @param sender_email [String] Sender email address
    # @param source_ip [String] Source IP address
    # @param envelope_from [String] Envelope sender address
    # @param additional_headers [Array<CakemailApiClient::AdditionalEmailHeader>] Additional email headers
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailLogResponse]
    def initialize(type: OMIT, timestamp: OMIT, email: OMIT, email_id: OMIT, group_id: OMIT, user_agent: OMIT,
                   clickthru_url: OMIT, dsn_message: OMIT, sender_name: OMIT, sender_email: OMIT, source_ip: OMIT, envelope_from: OMIT, additional_headers: OMIT, additional_properties: nil)
      @type = type if type != OMIT
      @timestamp = timestamp if timestamp != OMIT
      @email = email if email != OMIT
      @email_id = email_id if email_id != OMIT
      @group_id = group_id if group_id != OMIT
      @user_agent = user_agent if user_agent != OMIT
      @clickthru_url = clickthru_url if clickthru_url != OMIT
      @dsn_message = dsn_message if dsn_message != OMIT
      @sender_name = sender_name if sender_name != OMIT
      @sender_email = sender_email if sender_email != OMIT
      @source_ip = source_ip if source_ip != OMIT
      @envelope_from = envelope_from if envelope_from != OMIT
      @additional_headers = additional_headers if additional_headers != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "type": type,
        "timestamp": timestamp,
        "email": email,
        "email_id": email_id,
        "group_id": group_id,
        "user_agent": user_agent,
        "clickthru_url": clickthru_url,
        "dsn_message": dsn_message,
        "sender_name": sender_name,
        "sender_email": sender_email,
        "source_ip": source_ip,
        "envelope_from": envelope_from,
        "additional_headers": additional_headers
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of EmailLogResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailLogResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      type = struct["type"]
      timestamp = struct["timestamp"]
      email = struct["email"]
      email_id = struct["email_id"]
      group_id = struct["group_id"]
      if parsed_json["user_agent"].nil?
        user_agent = nil
      else
        user_agent = parsed_json["user_agent"].to_json
        user_agent = CakemailApiClient::UserInfo.from_json(json_object: user_agent)
      end
      clickthru_url = struct["clickthru_url"]
      dsn_message = struct["dsn_message"]
      sender_name = struct["sender_name"]
      sender_email = struct["sender_email"]
      source_ip = struct["source_ip"]
      envelope_from = struct["envelope_from"]
      additional_headers = parsed_json["additional_headers"]&.map do |v|
        v = v.to_json
        CakemailApiClient::AdditionalEmailHeader.from_json(json_object: v)
      end
      new(
        type: type,
        timestamp: timestamp,
        email: email,
        email_id: email_id,
        group_id: group_id,
        user_agent: user_agent,
        clickthru_url: clickthru_url,
        dsn_message: dsn_message,
        sender_name: sender_name,
        sender_email: sender_email,
        source_ip: source_ip,
        envelope_from: envelope_from,
        additional_headers: additional_headers,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailLogResponse to a JSON object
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
      obj.type&.is_a?(CakemailApiClient::EventTypeResponse) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.timestamp&.is_a?(Integer) != false || raise("Passed value for field obj.timestamp is not the expected type, validation failed.")
      obj.email&.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.email_id&.is_a?(Integer) != false || raise("Passed value for field obj.email_id is not the expected type, validation failed.")
      obj.group_id&.is_a?(Integer) != false || raise("Passed value for field obj.group_id is not the expected type, validation failed.")
      obj.user_agent.nil? || CakemailApiClient::UserInfo.validate_raw(obj: obj.user_agent)
      obj.clickthru_url&.is_a?(String) != false || raise("Passed value for field obj.clickthru_url is not the expected type, validation failed.")
      obj.dsn_message&.is_a?(String) != false || raise("Passed value for field obj.dsn_message is not the expected type, validation failed.")
      obj.sender_name&.is_a?(String) != false || raise("Passed value for field obj.sender_name is not the expected type, validation failed.")
      obj.sender_email&.is_a?(String) != false || raise("Passed value for field obj.sender_email is not the expected type, validation failed.")
      obj.source_ip&.is_a?(String) != false || raise("Passed value for field obj.source_ip is not the expected type, validation failed.")
      obj.envelope_from&.is_a?(String) != false || raise("Passed value for field obj.envelope_from is not the expected type, validation failed.")
      obj.additional_headers&.is_a?(Array) != false || raise("Passed value for field obj.additional_headers is not the expected type, validation failed.")
    end
  end
end
