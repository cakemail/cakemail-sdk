# frozen_string_literal: true

require_relative "email_api_stat_response"
require "ostruct"
require "json"

module CakemailApiClient
  class AccountStatResponse
    # @return [Integer] Total active contacts in the account
    attr_reader :active_contacts
    # @return [Integer] Total emails sent across all channels
    attr_reader :sent_emails
    # @return [Integer] Emails sent via campaigns
    attr_reader :sent_campaign_emails
    # @return [Integer] Emails sent via automations
    attr_reader :sent_action_emails
    # @return [Integer] Emails sent via transactional email
    attr_reader :sent_email_emails
    # @return [Float] Overall open rate percentage
    attr_reader :open_rate
    # @return [Float] Overall bounce rate percentage
    attr_reader :bounce_rate
    # @return [Float] Overall click rate percentage
    attr_reader :click_rate
    # @return [Float] Overall spam complaint rate percentage
    attr_reader :spam_rate
    # @return [Float] Overall unsubscribe rate percentage
    attr_reader :unsubscribe_rate
    # @return [Float] Email quota usage percentage
    attr_reader :emails_usage
    # @return [Float] Contact quota usage percentage
    attr_reader :contacts_usage
    # @return [Integer] Total hard bounces
    attr_reader :bounces_hard
    # @return [Float] Hard bounce rate percentage
    attr_reader :bounce_hard_rate
    # @return [Integer] Total spam complaints
    attr_reader :spams
    # @return [Integer] Number of contact lists in the account
    attr_reader :current_lists
    # @return [CakemailApiClient::EmailApiStatResponse] Email API statistics
    attr_reader :email_api
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param active_contacts [Integer] Total active contacts in the account
    # @param sent_emails [Integer] Total emails sent across all channels
    # @param sent_campaign_emails [Integer] Emails sent via campaigns
    # @param sent_action_emails [Integer] Emails sent via automations
    # @param sent_email_emails [Integer] Emails sent via transactional email
    # @param open_rate [Float] Overall open rate percentage
    # @param bounce_rate [Float] Overall bounce rate percentage
    # @param click_rate [Float] Overall click rate percentage
    # @param spam_rate [Float] Overall spam complaint rate percentage
    # @param unsubscribe_rate [Float] Overall unsubscribe rate percentage
    # @param emails_usage [Float] Email quota usage percentage
    # @param contacts_usage [Float] Contact quota usage percentage
    # @param bounces_hard [Integer] Total hard bounces
    # @param bounce_hard_rate [Float] Hard bounce rate percentage
    # @param spams [Integer] Total spam complaints
    # @param current_lists [Integer] Number of contact lists in the account
    # @param email_api [CakemailApiClient::EmailApiStatResponse] Email API statistics
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AccountStatResponse]
    def initialize(active_contacts:, sent_emails:, sent_campaign_emails:, sent_action_emails:, sent_email_emails:,
                   open_rate:, bounce_rate:, click_rate:, spam_rate:, unsubscribe_rate:, emails_usage:, contacts_usage:, bounces_hard:, bounce_hard_rate:, spams:, current_lists:, email_api: OMIT, additional_properties: nil)
      @active_contacts = active_contacts
      @sent_emails = sent_emails
      @sent_campaign_emails = sent_campaign_emails
      @sent_action_emails = sent_action_emails
      @sent_email_emails = sent_email_emails
      @open_rate = open_rate
      @bounce_rate = bounce_rate
      @click_rate = click_rate
      @spam_rate = spam_rate
      @unsubscribe_rate = unsubscribe_rate
      @emails_usage = emails_usage
      @contacts_usage = contacts_usage
      @bounces_hard = bounces_hard
      @bounce_hard_rate = bounce_hard_rate
      @spams = spams
      @current_lists = current_lists
      @email_api = email_api if email_api != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "active_contacts": active_contacts,
        "sent_emails": sent_emails,
        "sent_campaign_emails": sent_campaign_emails,
        "sent_action_emails": sent_action_emails,
        "sent_email_emails": sent_email_emails,
        "open_rate": open_rate,
        "bounce_rate": bounce_rate,
        "click_rate": click_rate,
        "spam_rate": spam_rate,
        "unsubscribe_rate": unsubscribe_rate,
        "emails_usage": emails_usage,
        "contacts_usage": contacts_usage,
        "bounces_hard": bounces_hard,
        "bounce_hard_rate": bounce_hard_rate,
        "spams": spams,
        "current_lists": current_lists,
        "email_api": email_api
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of AccountStatResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AccountStatResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      active_contacts = struct["active_contacts"]
      sent_emails = struct["sent_emails"]
      sent_campaign_emails = struct["sent_campaign_emails"]
      sent_action_emails = struct["sent_action_emails"]
      sent_email_emails = struct["sent_email_emails"]
      open_rate = struct["open_rate"]
      bounce_rate = struct["bounce_rate"]
      click_rate = struct["click_rate"]
      spam_rate = struct["spam_rate"]
      unsubscribe_rate = struct["unsubscribe_rate"]
      emails_usage = struct["emails_usage"]
      contacts_usage = struct["contacts_usage"]
      bounces_hard = struct["bounces_hard"]
      bounce_hard_rate = struct["bounce_hard_rate"]
      spams = struct["spams"]
      current_lists = struct["current_lists"]
      if parsed_json["email_api"].nil?
        email_api = nil
      else
        email_api = parsed_json["email_api"].to_json
        email_api = CakemailApiClient::EmailApiStatResponse.from_json(json_object: email_api)
      end
      new(
        active_contacts: active_contacts,
        sent_emails: sent_emails,
        sent_campaign_emails: sent_campaign_emails,
        sent_action_emails: sent_action_emails,
        sent_email_emails: sent_email_emails,
        open_rate: open_rate,
        bounce_rate: bounce_rate,
        click_rate: click_rate,
        spam_rate: spam_rate,
        unsubscribe_rate: unsubscribe_rate,
        emails_usage: emails_usage,
        contacts_usage: contacts_usage,
        bounces_hard: bounces_hard,
        bounce_hard_rate: bounce_hard_rate,
        spams: spams,
        current_lists: current_lists,
        email_api: email_api,
        additional_properties: struct
      )
    end

    # Serialize an instance of AccountStatResponse to a JSON object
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
      obj.active_contacts.is_a?(Integer) != false || raise("Passed value for field obj.active_contacts is not the expected type, validation failed.")
      obj.sent_emails.is_a?(Integer) != false || raise("Passed value for field obj.sent_emails is not the expected type, validation failed.")
      obj.sent_campaign_emails.is_a?(Integer) != false || raise("Passed value for field obj.sent_campaign_emails is not the expected type, validation failed.")
      obj.sent_action_emails.is_a?(Integer) != false || raise("Passed value for field obj.sent_action_emails is not the expected type, validation failed.")
      obj.sent_email_emails.is_a?(Integer) != false || raise("Passed value for field obj.sent_email_emails is not the expected type, validation failed.")
      obj.open_rate.is_a?(Float) != false || raise("Passed value for field obj.open_rate is not the expected type, validation failed.")
      obj.bounce_rate.is_a?(Float) != false || raise("Passed value for field obj.bounce_rate is not the expected type, validation failed.")
      obj.click_rate.is_a?(Float) != false || raise("Passed value for field obj.click_rate is not the expected type, validation failed.")
      obj.spam_rate.is_a?(Float) != false || raise("Passed value for field obj.spam_rate is not the expected type, validation failed.")
      obj.unsubscribe_rate.is_a?(Float) != false || raise("Passed value for field obj.unsubscribe_rate is not the expected type, validation failed.")
      obj.emails_usage.is_a?(Float) != false || raise("Passed value for field obj.emails_usage is not the expected type, validation failed.")
      obj.contacts_usage.is_a?(Float) != false || raise("Passed value for field obj.contacts_usage is not the expected type, validation failed.")
      obj.bounces_hard.is_a?(Integer) != false || raise("Passed value for field obj.bounces_hard is not the expected type, validation failed.")
      obj.bounce_hard_rate.is_a?(Float) != false || raise("Passed value for field obj.bounce_hard_rate is not the expected type, validation failed.")
      obj.spams.is_a?(Integer) != false || raise("Passed value for field obj.spams is not the expected type, validation failed.")
      obj.current_lists.is_a?(Integer) != false || raise("Passed value for field obj.current_lists is not the expected type, validation failed.")
      obj.email_api.nil? || CakemailApiClient::EmailApiStatResponse.validate_raw(obj: obj.email_api)
    end
  end
end
