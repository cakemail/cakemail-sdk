# frozen_string_literal: true

require_relative "email_api_event_type"
require_relative "email_api_summary_item_submitted_time"
require_relative "email_api_summary_item_delivered_time"
require_relative "email_api_summary_item_first_open_time"
require_relative "email_api_summary_item_first_click_time"
require_relative "email_api_summary_item_first_engagement_time"
require_relative "email_api_summary_item_last_engagement_time"
require "ostruct"
require "json"

module CakemailApiClient
  class EmailApiSummaryItem
    # @return [String] ID of the email
    attr_reader :email_id
    # @return [CakemailApiClient::EmailApiEventType] Current status of the email
    attr_reader :status
    # @return [String] Recipient email address
    attr_reader :email
    # @return [String] Email subject line
    attr_reader :subject
    # @return [Array<String>] Tags associated with the email
    attr_reader :tags
    # @return [String] Email delivery provider
    attr_reader :provider
    # @return [CakemailApiClient::EmailApiSummaryItemSubmittedTime] Time the email was submitted
    attr_reader :submitted_time
    # @return [CakemailApiClient::EmailApiSummaryItemDeliveredTime] Time the email was delivered
    attr_reader :delivered_time
    # @return [CakemailApiClient::EmailApiSummaryItemFirstOpenTime] Time of the first open
    attr_reader :first_open_time
    # @return [CakemailApiClient::EmailApiSummaryItemFirstClickTime] Time of the first click
    attr_reader :first_click_time
    # @return [CakemailApiClient::EmailApiSummaryItemFirstEngagementTime] Time of the first engagement (open or click)
    attr_reader :first_engagement_time
    # @return [CakemailApiClient::EmailApiSummaryItemLastEngagementTime] Time of the most recent engagement
    attr_reader :last_engagement_time
    # @return [Boolean] Whether the recipient unsubscribed
    attr_reader :unsubscribed
    # @return [Boolean] Whether the recipient globally unsubscribed
    attr_reader :global_unsubscribed
    # @return [Boolean] Whether the email soft bounced
    attr_reader :soft_bounce
    # @return [Boolean] Whether the email hard bounced
    attr_reader :hard_bounce
    # @return [Boolean] Whether the email was reported as spam
    attr_reader :reported_as_spam
    # @return [Integer] Total number of opens
    attr_reader :open
    # @return [Integer] Total number of clicks
    attr_reader :click
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email_id [String] ID of the email
    # @param status [CakemailApiClient::EmailApiEventType] Current status of the email
    # @param email [String] Recipient email address
    # @param subject [String] Email subject line
    # @param tags [Array<String>] Tags associated with the email
    # @param provider [String] Email delivery provider
    # @param submitted_time [CakemailApiClient::EmailApiSummaryItemSubmittedTime] Time the email was submitted
    # @param delivered_time [CakemailApiClient::EmailApiSummaryItemDeliveredTime] Time the email was delivered
    # @param first_open_time [CakemailApiClient::EmailApiSummaryItemFirstOpenTime] Time of the first open
    # @param first_click_time [CakemailApiClient::EmailApiSummaryItemFirstClickTime] Time of the first click
    # @param first_engagement_time [CakemailApiClient::EmailApiSummaryItemFirstEngagementTime] Time of the first engagement (open or click)
    # @param last_engagement_time [CakemailApiClient::EmailApiSummaryItemLastEngagementTime] Time of the most recent engagement
    # @param unsubscribed [Boolean] Whether the recipient unsubscribed
    # @param global_unsubscribed [Boolean] Whether the recipient globally unsubscribed
    # @param soft_bounce [Boolean] Whether the email soft bounced
    # @param hard_bounce [Boolean] Whether the email hard bounced
    # @param reported_as_spam [Boolean] Whether the email was reported as spam
    # @param open [Integer] Total number of opens
    # @param click [Integer] Total number of clicks
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailApiSummaryItem]
    def initialize(email_id:, status:, email:, submitted_time:, subject: OMIT, tags: OMIT, provider: OMIT,
                   delivered_time: OMIT, first_open_time: OMIT, first_click_time: OMIT, first_engagement_time: OMIT, last_engagement_time: OMIT, unsubscribed: OMIT, global_unsubscribed: OMIT, soft_bounce: OMIT, hard_bounce: OMIT, reported_as_spam: OMIT, open: OMIT, click: OMIT, additional_properties: nil)
      @email_id = email_id
      @status = status
      @email = email
      @subject = subject if subject != OMIT
      @tags = tags if tags != OMIT
      @provider = provider if provider != OMIT
      @submitted_time = submitted_time
      @delivered_time = delivered_time if delivered_time != OMIT
      @first_open_time = first_open_time if first_open_time != OMIT
      @first_click_time = first_click_time if first_click_time != OMIT
      @first_engagement_time = first_engagement_time if first_engagement_time != OMIT
      @last_engagement_time = last_engagement_time if last_engagement_time != OMIT
      @unsubscribed = unsubscribed if unsubscribed != OMIT
      @global_unsubscribed = global_unsubscribed if global_unsubscribed != OMIT
      @soft_bounce = soft_bounce if soft_bounce != OMIT
      @hard_bounce = hard_bounce if hard_bounce != OMIT
      @reported_as_spam = reported_as_spam if reported_as_spam != OMIT
      @open = open if open != OMIT
      @click = click if click != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "email_id": email_id,
        "status": status,
        "email": email,
        "subject": subject,
        "tags": tags,
        "provider": provider,
        "submitted_time": submitted_time,
        "delivered_time": delivered_time,
        "first_open_time": first_open_time,
        "first_click_time": first_click_time,
        "first_engagement_time": first_engagement_time,
        "last_engagement_time": last_engagement_time,
        "unsubscribed": unsubscribed,
        "global_unsubscribed": global_unsubscribed,
        "soft_bounce": soft_bounce,
        "hard_bounce": hard_bounce,
        "reported_as_spam": reported_as_spam,
        "open": open,
        "click": click
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of EmailApiSummaryItem
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailApiSummaryItem]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      email_id = struct["email_id"]
      status = struct["status"]
      email = struct["email"]
      subject = struct["subject"]
      tags = struct["tags"]
      provider = struct["provider"]
      if parsed_json["submitted_time"].nil?
        submitted_time = nil
      else
        submitted_time = parsed_json["submitted_time"].to_json
        submitted_time = CakemailApiClient::EmailApiSummaryItemSubmittedTime.from_json(json_object: submitted_time)
      end
      if parsed_json["delivered_time"].nil?
        delivered_time = nil
      else
        delivered_time = parsed_json["delivered_time"].to_json
        delivered_time = CakemailApiClient::EmailApiSummaryItemDeliveredTime.from_json(json_object: delivered_time)
      end
      if parsed_json["first_open_time"].nil?
        first_open_time = nil
      else
        first_open_time = parsed_json["first_open_time"].to_json
        first_open_time = CakemailApiClient::EmailApiSummaryItemFirstOpenTime.from_json(json_object: first_open_time)
      end
      if parsed_json["first_click_time"].nil?
        first_click_time = nil
      else
        first_click_time = parsed_json["first_click_time"].to_json
        first_click_time = CakemailApiClient::EmailApiSummaryItemFirstClickTime.from_json(json_object: first_click_time)
      end
      if parsed_json["first_engagement_time"].nil?
        first_engagement_time = nil
      else
        first_engagement_time = parsed_json["first_engagement_time"].to_json
        first_engagement_time = CakemailApiClient::EmailApiSummaryItemFirstEngagementTime.from_json(json_object: first_engagement_time)
      end
      if parsed_json["last_engagement_time"].nil?
        last_engagement_time = nil
      else
        last_engagement_time = parsed_json["last_engagement_time"].to_json
        last_engagement_time = CakemailApiClient::EmailApiSummaryItemLastEngagementTime.from_json(json_object: last_engagement_time)
      end
      unsubscribed = struct["unsubscribed"]
      global_unsubscribed = struct["global_unsubscribed"]
      soft_bounce = struct["soft_bounce"]
      hard_bounce = struct["hard_bounce"]
      reported_as_spam = struct["reported_as_spam"]
      open = struct["open"]
      click = struct["click"]
      new(
        email_id: email_id,
        status: status,
        email: email,
        subject: subject,
        tags: tags,
        provider: provider,
        submitted_time: submitted_time,
        delivered_time: delivered_time,
        first_open_time: first_open_time,
        first_click_time: first_click_time,
        first_engagement_time: first_engagement_time,
        last_engagement_time: last_engagement_time,
        unsubscribed: unsubscribed,
        global_unsubscribed: global_unsubscribed,
        soft_bounce: soft_bounce,
        hard_bounce: hard_bounce,
        reported_as_spam: reported_as_spam,
        open: open,
        click: click,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailApiSummaryItem to a JSON object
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
      obj.email_id.is_a?(String) != false || raise("Passed value for field obj.email_id is not the expected type, validation failed.")
      obj.status.is_a?(CakemailApiClient::EmailApiEventType) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.subject&.is_a?(String) != false || raise("Passed value for field obj.subject is not the expected type, validation failed.")
      obj.tags&.is_a?(Array) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      obj.provider&.is_a?(String) != false || raise("Passed value for field obj.provider is not the expected type, validation failed.")
      CakemailApiClient::EmailApiSummaryItemSubmittedTime.validate_raw(obj: obj.submitted_time)
      obj.delivered_time.nil? || CakemailApiClient::EmailApiSummaryItemDeliveredTime.validate_raw(obj: obj.delivered_time)
      obj.first_open_time.nil? || CakemailApiClient::EmailApiSummaryItemFirstOpenTime.validate_raw(obj: obj.first_open_time)
      obj.first_click_time.nil? || CakemailApiClient::EmailApiSummaryItemFirstClickTime.validate_raw(obj: obj.first_click_time)
      obj.first_engagement_time.nil? || CakemailApiClient::EmailApiSummaryItemFirstEngagementTime.validate_raw(obj: obj.first_engagement_time)
      obj.last_engagement_time.nil? || CakemailApiClient::EmailApiSummaryItemLastEngagementTime.validate_raw(obj: obj.last_engagement_time)
      obj.unsubscribed&.is_a?(Boolean) != false || raise("Passed value for field obj.unsubscribed is not the expected type, validation failed.")
      obj.global_unsubscribed&.is_a?(Boolean) != false || raise("Passed value for field obj.global_unsubscribed is not the expected type, validation failed.")
      obj.soft_bounce&.is_a?(Boolean) != false || raise("Passed value for field obj.soft_bounce is not the expected type, validation failed.")
      obj.hard_bounce&.is_a?(Boolean) != false || raise("Passed value for field obj.hard_bounce is not the expected type, validation failed.")
      obj.reported_as_spam&.is_a?(Boolean) != false || raise("Passed value for field obj.reported_as_spam is not the expected type, validation failed.")
      obj.open&.is_a?(Integer) != false || raise("Passed value for field obj.open is not the expected type, validation failed.")
      obj.click&.is_a?(Integer) != false || raise("Passed value for field obj.click is not the expected type, validation failed.")
    end
  end
end
