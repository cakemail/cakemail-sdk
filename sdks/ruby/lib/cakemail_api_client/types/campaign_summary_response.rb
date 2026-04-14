# frozen_string_literal: true

require_relative "audience_summary_response"
require_relative "campaign_type"
require_relative "list_sender_response"
require_relative "campaign_status"
require "ostruct"
require "json"

module CakemailApiClient
  class CampaignSummaryResponse
    # @return [Integer] Unique campaign identifier
    attr_reader :id
    # @return [String] Campaign name
    attr_reader :name
    # @return [CakemailApiClient::AudienceSummaryResponse] Target audience (list and optional segment)
    attr_reader :audience
    # @return [CakemailApiClient::CampaignType] Campaign type
    attr_reader :type
    # @return [Integer] Creation timestamp (Unix epoch)
    attr_reader :created_on
    # @return [Integer] Scheduled delivery timestamp (Unix epoch)
    attr_reader :scheduled_for
    # @return [Integer] When the campaign was scheduled (Unix epoch)
    attr_reader :scheduled_on
    # @return [CakemailApiClient::ListSenderResponse] Sender name and email
    attr_reader :sender
    # @return [String] Next step needed before scheduling
    attr_reader :next_building_step
    # @return [CakemailApiClient::CampaignStatus] Campaign lifecycle status
    attr_reader :status
    # @return [Boolean] Whether the campaign is suspended/paused
    attr_reader :suspended
    # @return [Boolean] Whether the campaign is over the limits of your plan
    attr_reader :over_limit
    # @return [Boolean] Whether the campaign is under review and on hold
    attr_reader :under_review
    # @return [String] URL to view the campaign in a browser
    attr_reader :web_email_link
    # @return [String] URL to the campaign thumbnail image
    attr_reader :thumbnail_url
    # @return [Integer] Last update timestamp (Unix epoch)
    attr_reader :updated_on
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Unique campaign identifier
    # @param name [String] Campaign name
    # @param audience [CakemailApiClient::AudienceSummaryResponse] Target audience (list and optional segment)
    # @param type [CakemailApiClient::CampaignType] Campaign type
    # @param created_on [Integer] Creation timestamp (Unix epoch)
    # @param scheduled_for [Integer] Scheduled delivery timestamp (Unix epoch)
    # @param scheduled_on [Integer] When the campaign was scheduled (Unix epoch)
    # @param sender [CakemailApiClient::ListSenderResponse] Sender name and email
    # @param next_building_step [String] Next step needed before scheduling
    # @param status [CakemailApiClient::CampaignStatus] Campaign lifecycle status
    # @param suspended [Boolean] Whether the campaign is suspended/paused
    # @param over_limit [Boolean] Whether the campaign is over the limits of your plan
    # @param under_review [Boolean] Whether the campaign is under review and on hold
    # @param web_email_link [String] URL to view the campaign in a browser
    # @param thumbnail_url [String] URL to the campaign thumbnail image
    # @param updated_on [Integer] Last update timestamp (Unix epoch)
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CampaignSummaryResponse]
    def initialize(id:, name: OMIT, audience: OMIT, type: OMIT, created_on: OMIT, scheduled_for: OMIT,
                   scheduled_on: OMIT, sender: OMIT, next_building_step: OMIT, status: OMIT, suspended: OMIT, over_limit: OMIT, under_review: OMIT, web_email_link: OMIT, thumbnail_url: OMIT, updated_on: OMIT, additional_properties: nil)
      @id = id
      @name = name if name != OMIT
      @audience = audience if audience != OMIT
      @type = type if type != OMIT
      @created_on = created_on if created_on != OMIT
      @scheduled_for = scheduled_for if scheduled_for != OMIT
      @scheduled_on = scheduled_on if scheduled_on != OMIT
      @sender = sender if sender != OMIT
      @next_building_step = next_building_step if next_building_step != OMIT
      @status = status if status != OMIT
      @suspended = suspended if suspended != OMIT
      @over_limit = over_limit if over_limit != OMIT
      @under_review = under_review if under_review != OMIT
      @web_email_link = web_email_link if web_email_link != OMIT
      @thumbnail_url = thumbnail_url if thumbnail_url != OMIT
      @updated_on = updated_on if updated_on != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "audience": audience,
        "type": type,
        "created_on": created_on,
        "scheduled_for": scheduled_for,
        "scheduled_on": scheduled_on,
        "sender": sender,
        "next_building_step": next_building_step,
        "status": status,
        "suspended": suspended,
        "over_limit": over_limit,
        "under_review": under_review,
        "web_email_link": web_email_link,
        "thumbnail_url": thumbnail_url,
        "updated_on": updated_on
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CampaignSummaryResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CampaignSummaryResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      name = struct["name"]
      if parsed_json["audience"].nil?
        audience = nil
      else
        audience = parsed_json["audience"].to_json
        audience = CakemailApiClient::AudienceSummaryResponse.from_json(json_object: audience)
      end
      type = struct["type"]
      created_on = struct["created_on"]
      scheduled_for = struct["scheduled_for"]
      scheduled_on = struct["scheduled_on"]
      if parsed_json["sender"].nil?
        sender = nil
      else
        sender = parsed_json["sender"].to_json
        sender = CakemailApiClient::ListSenderResponse.from_json(json_object: sender)
      end
      next_building_step = struct["next_building_step"]
      status = struct["status"]
      suspended = struct["suspended"]
      over_limit = struct["over_limit"]
      under_review = struct["under_review"]
      web_email_link = struct["web_email_link"]
      thumbnail_url = struct["thumbnail_url"]
      updated_on = struct["updated_on"]
      new(
        id: id,
        name: name,
        audience: audience,
        type: type,
        created_on: created_on,
        scheduled_for: scheduled_for,
        scheduled_on: scheduled_on,
        sender: sender,
        next_building_step: next_building_step,
        status: status,
        suspended: suspended,
        over_limit: over_limit,
        under_review: under_review,
        web_email_link: web_email_link,
        thumbnail_url: thumbnail_url,
        updated_on: updated_on,
        additional_properties: struct
      )
    end

    # Serialize an instance of CampaignSummaryResponse to a JSON object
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
      obj.name&.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.audience.nil? || CakemailApiClient::AudienceSummaryResponse.validate_raw(obj: obj.audience)
      obj.type&.is_a?(CakemailApiClient::CampaignType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.created_on&.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.scheduled_for&.is_a?(Integer) != false || raise("Passed value for field obj.scheduled_for is not the expected type, validation failed.")
      obj.scheduled_on&.is_a?(Integer) != false || raise("Passed value for field obj.scheduled_on is not the expected type, validation failed.")
      obj.sender.nil? || CakemailApiClient::ListSenderResponse.validate_raw(obj: obj.sender)
      obj.next_building_step&.is_a?(String) != false || raise("Passed value for field obj.next_building_step is not the expected type, validation failed.")
      obj.status&.is_a?(CakemailApiClient::CampaignStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.suspended&.is_a?(Boolean) != false || raise("Passed value for field obj.suspended is not the expected type, validation failed.")
      obj.over_limit&.is_a?(Boolean) != false || raise("Passed value for field obj.over_limit is not the expected type, validation failed.")
      obj.under_review&.is_a?(Boolean) != false || raise("Passed value for field obj.under_review is not the expected type, validation failed.")
      obj.web_email_link&.is_a?(String) != false || raise("Passed value for field obj.web_email_link is not the expected type, validation failed.")
      obj.thumbnail_url&.is_a?(String) != false || raise("Passed value for field obj.thumbnail_url is not the expected type, validation failed.")
      obj.updated_on&.is_a?(Integer) != false || raise("Passed value for field obj.updated_on is not the expected type, validation failed.")
    end
  end
end
