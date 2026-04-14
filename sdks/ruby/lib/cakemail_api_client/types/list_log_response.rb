# frozen_string_literal: true

require_relative "event_type_response"
require_relative "user_info"
require_relative "subscription_type_response"
require "ostruct"
require "json"

module CakemailApiClient
  class ListLogResponse
    # @return [Integer] Log entry ID
    attr_reader :id
    # @return [Integer] ID of the contact
    attr_reader :contact_id
    # @return [String] Contact email address
    attr_reader :email
    # @return [CakemailApiClient::EventTypeResponse] Type of event
    attr_reader :type
    # @return [Integer] Unix timestamp of the event
    attr_reader :timestamp
    # @return [Integer] Number of times this event occurred
    attr_reader :occurrences
    # @return [CakemailApiClient::UserInfo] User agent details
    attr_reader :user_agent
    # @return [Integer] ID of the associated campaign
    attr_reader :campaign_id
    # @return [String] URL that was clicked
    attr_reader :clickthru_url
    # @return [String] Delivery status notification message
    attr_reader :dsn_message
    # @return [String] Reason given for unsubscribing
    attr_reader :unsub_reason
    # @return [CakemailApiClient::SubscriptionTypeResponse] Type of subscription event
    attr_reader :subscription_type
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Log entry ID
    # @param contact_id [Integer] ID of the contact
    # @param email [String] Contact email address
    # @param type [CakemailApiClient::EventTypeResponse] Type of event
    # @param timestamp [Integer] Unix timestamp of the event
    # @param occurrences [Integer] Number of times this event occurred
    # @param user_agent [CakemailApiClient::UserInfo] User agent details
    # @param campaign_id [Integer] ID of the associated campaign
    # @param clickthru_url [String] URL that was clicked
    # @param dsn_message [String] Delivery status notification message
    # @param unsub_reason [String] Reason given for unsubscribing
    # @param subscription_type [CakemailApiClient::SubscriptionTypeResponse] Type of subscription event
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ListLogResponse]
    def initialize(id: OMIT, contact_id: OMIT, email: OMIT, type: OMIT, timestamp: OMIT, occurrences: OMIT,
                   user_agent: OMIT, campaign_id: OMIT, clickthru_url: OMIT, dsn_message: OMIT, unsub_reason: OMIT, subscription_type: OMIT, additional_properties: nil)
      @id = id if id != OMIT
      @contact_id = contact_id if contact_id != OMIT
      @email = email if email != OMIT
      @type = type if type != OMIT
      @timestamp = timestamp if timestamp != OMIT
      @occurrences = occurrences if occurrences != OMIT
      @user_agent = user_agent if user_agent != OMIT
      @campaign_id = campaign_id if campaign_id != OMIT
      @clickthru_url = clickthru_url if clickthru_url != OMIT
      @dsn_message = dsn_message if dsn_message != OMIT
      @unsub_reason = unsub_reason if unsub_reason != OMIT
      @subscription_type = subscription_type if subscription_type != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "contact_id": contact_id,
        "email": email,
        "type": type,
        "timestamp": timestamp,
        "occurrences": occurrences,
        "user_agent": user_agent,
        "campaign_id": campaign_id,
        "clickthru_url": clickthru_url,
        "dsn_message": dsn_message,
        "unsub_reason": unsub_reason,
        "subscription_type": subscription_type
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ListLogResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ListLogResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      contact_id = struct["contact_id"]
      email = struct["email"]
      type = struct["type"]
      timestamp = struct["timestamp"]
      occurrences = struct["occurrences"]
      if parsed_json["user_agent"].nil?
        user_agent = nil
      else
        user_agent = parsed_json["user_agent"].to_json
        user_agent = CakemailApiClient::UserInfo.from_json(json_object: user_agent)
      end
      campaign_id = struct["campaign_id"]
      clickthru_url = struct["clickthru_url"]
      dsn_message = struct["dsn_message"]
      unsub_reason = struct["unsub_reason"]
      subscription_type = struct["subscription_type"]
      new(
        id: id,
        contact_id: contact_id,
        email: email,
        type: type,
        timestamp: timestamp,
        occurrences: occurrences,
        user_agent: user_agent,
        campaign_id: campaign_id,
        clickthru_url: clickthru_url,
        dsn_message: dsn_message,
        unsub_reason: unsub_reason,
        subscription_type: subscription_type,
        additional_properties: struct
      )
    end

    # Serialize an instance of ListLogResponse to a JSON object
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
      obj.id&.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.contact_id&.is_a?(Integer) != false || raise("Passed value for field obj.contact_id is not the expected type, validation failed.")
      obj.email&.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.type&.is_a?(CakemailApiClient::EventTypeResponse) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.timestamp&.is_a?(Integer) != false || raise("Passed value for field obj.timestamp is not the expected type, validation failed.")
      obj.occurrences&.is_a?(Integer) != false || raise("Passed value for field obj.occurrences is not the expected type, validation failed.")
      obj.user_agent.nil? || CakemailApiClient::UserInfo.validate_raw(obj: obj.user_agent)
      obj.campaign_id&.is_a?(Integer) != false || raise("Passed value for field obj.campaign_id is not the expected type, validation failed.")
      obj.clickthru_url&.is_a?(String) != false || raise("Passed value for field obj.clickthru_url is not the expected type, validation failed.")
      obj.dsn_message&.is_a?(String) != false || raise("Passed value for field obj.dsn_message is not the expected type, validation failed.")
      obj.unsub_reason&.is_a?(String) != false || raise("Passed value for field obj.unsub_reason is not the expected type, validation failed.")
      obj.subscription_type&.is_a?(CakemailApiClient::SubscriptionTypeResponse) != false || raise("Passed value for field obj.subscription_type is not the expected type, validation failed.")
    end
  end
end
