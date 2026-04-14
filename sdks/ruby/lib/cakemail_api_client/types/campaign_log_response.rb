# frozen_string_literal: true

require_relative "event_type_response"
require_relative "user_info"
require "ostruct"
require "json"

module CakemailApiClient
  class CampaignLogResponse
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
    # @return [String] URL that was clicked
    attr_reader :clickthru_url
    # @return [CakemailApiClient::UserInfo] User agent details
    attr_reader :user_agent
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
    # @param clickthru_url [String] URL that was clicked
    # @param user_agent [CakemailApiClient::UserInfo] User agent details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CampaignLogResponse]
    def initialize(id:, contact_id:, email: OMIT, type: OMIT, timestamp: OMIT, occurrences: OMIT, clickthru_url: OMIT,
                   user_agent: OMIT, additional_properties: nil)
      @id = id
      @contact_id = contact_id
      @email = email if email != OMIT
      @type = type if type != OMIT
      @timestamp = timestamp if timestamp != OMIT
      @occurrences = occurrences if occurrences != OMIT
      @clickthru_url = clickthru_url if clickthru_url != OMIT
      @user_agent = user_agent if user_agent != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "contact_id": contact_id,
        "email": email,
        "type": type,
        "timestamp": timestamp,
        "occurrences": occurrences,
        "clickthru_url": clickthru_url,
        "user_agent": user_agent
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CampaignLogResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CampaignLogResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      contact_id = struct["contact_id"]
      email = struct["email"]
      type = struct["type"]
      timestamp = struct["timestamp"]
      occurrences = struct["occurrences"]
      clickthru_url = struct["clickthru_url"]
      if parsed_json["user_agent"].nil?
        user_agent = nil
      else
        user_agent = parsed_json["user_agent"].to_json
        user_agent = CakemailApiClient::UserInfo.from_json(json_object: user_agent)
      end
      new(
        id: id,
        contact_id: contact_id,
        email: email,
        type: type,
        timestamp: timestamp,
        occurrences: occurrences,
        clickthru_url: clickthru_url,
        user_agent: user_agent,
        additional_properties: struct
      )
    end

    # Serialize an instance of CampaignLogResponse to a JSON object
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
      obj.id.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.contact_id.is_a?(Integer) != false || raise("Passed value for field obj.contact_id is not the expected type, validation failed.")
      obj.email&.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.type&.is_a?(CakemailApiClient::EventTypeResponse) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.timestamp&.is_a?(Integer) != false || raise("Passed value for field obj.timestamp is not the expected type, validation failed.")
      obj.occurrences&.is_a?(Integer) != false || raise("Passed value for field obj.occurrences is not the expected type, validation failed.")
      obj.clickthru_url&.is_a?(String) != false || raise("Passed value for field obj.clickthru_url is not the expected type, validation failed.")
      obj.user_agent.nil? || CakemailApiClient::UserInfo.validate_raw(obj: obj.user_agent)
    end
  end
end
