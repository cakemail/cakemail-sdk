# frozen_string_literal: true

require_relative "email_api_event_type"
require_relative "email_sender_response"
require_relative "email_content_response"
require_relative "email_tracking_response"
require_relative "additional_email_header"
require "ostruct"
require "json"

module CakemailApiClient
  class GetEmailResponse
    # @return [String] Unique identifier of the email
    attr_reader :email_id
    # @return [CakemailApiClient::EmailApiEventType] Current delivery status of the email
    attr_reader :status
    # @return [String] Recipient email address
    attr_reader :email
    # @return [String] Email delivery provider
    attr_reader :provider
    # @return [Integer] Submission timestamp as Unix epoch
    attr_reader :submitted_time
    # @return [Boolean] Whether recipient unsubscribed
    attr_reader :unsubscribed
    # @return [Boolean] Whether recipient globally unsubscribed
    attr_reader :global_unsubscribed
    # @return [Boolean] Whether the email soft bounced
    attr_reader :soft_bounced
    # @return [Boolean] Whether the email hard bounced
    attr_reader :hard_bounced
    # @return [Boolean] Whether the email was reported as spam
    attr_reader :reported_as_spam
    # @return [Integer] Number of times the email was opened
    attr_reader :open
    # @return [Integer] Number of link clicks in the email
    attr_reader :click
    # @return [Integer] ID of the contact list
    attr_reader :list_id
    # @return [Array<String>] Tags associated with the email
    attr_reader :tags
    # @return [CakemailApiClient::EmailSenderResponse] Sender information
    attr_reader :sender
    # @return [CakemailApiClient::EmailContentResponse] Email content details
    attr_reader :content
    # @return [CakemailApiClient::EmailTrackingResponse] Tracking configuration
    attr_reader :tracking
    # @return [Array<CakemailApiClient::AdditionalEmailHeader>] Additional email headers
    attr_reader :additional_headers
    # @return [String] URL to the email thumbnail image
    attr_reader :thumbnail_url
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email_id [String] Unique identifier of the email
    # @param status [CakemailApiClient::EmailApiEventType] Current delivery status of the email
    # @param email [String] Recipient email address
    # @param provider [String] Email delivery provider
    # @param submitted_time [Integer] Submission timestamp as Unix epoch
    # @param unsubscribed [Boolean] Whether recipient unsubscribed
    # @param global_unsubscribed [Boolean] Whether recipient globally unsubscribed
    # @param soft_bounced [Boolean] Whether the email soft bounced
    # @param hard_bounced [Boolean] Whether the email hard bounced
    # @param reported_as_spam [Boolean] Whether the email was reported as spam
    # @param open [Integer] Number of times the email was opened
    # @param click [Integer] Number of link clicks in the email
    # @param list_id [Integer] ID of the contact list
    # @param tags [Array<String>] Tags associated with the email
    # @param sender [CakemailApiClient::EmailSenderResponse] Sender information
    # @param content [CakemailApiClient::EmailContentResponse] Email content details
    # @param tracking [CakemailApiClient::EmailTrackingResponse] Tracking configuration
    # @param additional_headers [Array<CakemailApiClient::AdditionalEmailHeader>] Additional email headers
    # @param thumbnail_url [String] URL to the email thumbnail image
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::GetEmailResponse]
    def initialize(email_id:, status:, email:, submitted_time:, sender:, content:, tracking:, provider: OMIT, unsubscribed: OMIT,
                   global_unsubscribed: OMIT, soft_bounced: OMIT, hard_bounced: OMIT, reported_as_spam: OMIT, open: OMIT, click: OMIT, list_id: OMIT, tags: OMIT, additional_headers: OMIT, thumbnail_url: OMIT, additional_properties: nil)
      @email_id = email_id
      @status = status
      @email = email
      @provider = provider if provider != OMIT
      @submitted_time = submitted_time
      @unsubscribed = unsubscribed if unsubscribed != OMIT
      @global_unsubscribed = global_unsubscribed if global_unsubscribed != OMIT
      @soft_bounced = soft_bounced if soft_bounced != OMIT
      @hard_bounced = hard_bounced if hard_bounced != OMIT
      @reported_as_spam = reported_as_spam if reported_as_spam != OMIT
      @open = open if open != OMIT
      @click = click if click != OMIT
      @list_id = list_id if list_id != OMIT
      @tags = tags if tags != OMIT
      @sender = sender
      @content = content
      @tracking = tracking
      @additional_headers = additional_headers if additional_headers != OMIT
      @thumbnail_url = thumbnail_url if thumbnail_url != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "email_id": email_id,
        "status": status,
        "email": email,
        "provider": provider,
        "submitted_time": submitted_time,
        "unsubscribed": unsubscribed,
        "global_unsubscribed": global_unsubscribed,
        "soft_bounced": soft_bounced,
        "hard_bounced": hard_bounced,
        "reported_as_spam": reported_as_spam,
        "open": open,
        "click": click,
        "list_id": list_id,
        "tags": tags,
        "sender": sender,
        "content": content,
        "tracking": tracking,
        "additional_headers": additional_headers,
        "thumbnail_url": thumbnail_url
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of GetEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::GetEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      email_id = struct["email_id"]
      status = struct["status"]
      email = struct["email"]
      provider = struct["provider"]
      submitted_time = struct["submitted_time"]
      unsubscribed = struct["unsubscribed"]
      global_unsubscribed = struct["global_unsubscribed"]
      soft_bounced = struct["soft_bounced"]
      hard_bounced = struct["hard_bounced"]
      reported_as_spam = struct["reported_as_spam"]
      open = struct["open"]
      click = struct["click"]
      list_id = struct["list_id"]
      tags = struct["tags"]
      if parsed_json["sender"].nil?
        sender = nil
      else
        sender = parsed_json["sender"].to_json
        sender = CakemailApiClient::EmailSenderResponse.from_json(json_object: sender)
      end
      if parsed_json["content"].nil?
        content = nil
      else
        content = parsed_json["content"].to_json
        content = CakemailApiClient::EmailContentResponse.from_json(json_object: content)
      end
      if parsed_json["tracking"].nil?
        tracking = nil
      else
        tracking = parsed_json["tracking"].to_json
        tracking = CakemailApiClient::EmailTrackingResponse.from_json(json_object: tracking)
      end
      additional_headers = parsed_json["additional_headers"]&.map do |v|
        v = v.to_json
        CakemailApiClient::AdditionalEmailHeader.from_json(json_object: v)
      end
      thumbnail_url = struct["thumbnail_url"]
      new(
        email_id: email_id,
        status: status,
        email: email,
        provider: provider,
        submitted_time: submitted_time,
        unsubscribed: unsubscribed,
        global_unsubscribed: global_unsubscribed,
        soft_bounced: soft_bounced,
        hard_bounced: hard_bounced,
        reported_as_spam: reported_as_spam,
        open: open,
        click: click,
        list_id: list_id,
        tags: tags,
        sender: sender,
        content: content,
        tracking: tracking,
        additional_headers: additional_headers,
        thumbnail_url: thumbnail_url,
        additional_properties: struct
      )
    end

    # Serialize an instance of GetEmailResponse to a JSON object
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
      obj.provider&.is_a?(String) != false || raise("Passed value for field obj.provider is not the expected type, validation failed.")
      obj.submitted_time.is_a?(Integer) != false || raise("Passed value for field obj.submitted_time is not the expected type, validation failed.")
      obj.unsubscribed&.is_a?(Boolean) != false || raise("Passed value for field obj.unsubscribed is not the expected type, validation failed.")
      obj.global_unsubscribed&.is_a?(Boolean) != false || raise("Passed value for field obj.global_unsubscribed is not the expected type, validation failed.")
      obj.soft_bounced&.is_a?(Boolean) != false || raise("Passed value for field obj.soft_bounced is not the expected type, validation failed.")
      obj.hard_bounced&.is_a?(Boolean) != false || raise("Passed value for field obj.hard_bounced is not the expected type, validation failed.")
      obj.reported_as_spam&.is_a?(Boolean) != false || raise("Passed value for field obj.reported_as_spam is not the expected type, validation failed.")
      obj.open&.is_a?(Integer) != false || raise("Passed value for field obj.open is not the expected type, validation failed.")
      obj.click&.is_a?(Integer) != false || raise("Passed value for field obj.click is not the expected type, validation failed.")
      obj.list_id&.is_a?(Integer) != false || raise("Passed value for field obj.list_id is not the expected type, validation failed.")
      obj.tags&.is_a?(Array) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      CakemailApiClient::EmailSenderResponse.validate_raw(obj: obj.sender)
      CakemailApiClient::EmailContentResponse.validate_raw(obj: obj.content)
      CakemailApiClient::EmailTrackingResponse.validate_raw(obj: obj.tracking)
      obj.additional_headers&.is_a?(Array) != false || raise("Passed value for field obj.additional_headers is not the expected type, validation failed.")
      obj.thumbnail_url&.is_a?(String) != false || raise("Passed value for field obj.thumbnail_url is not the expected type, validation failed.")
    end
  end
end
