# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ListStatResponse
    # @return [Integer] Number of active contacts
    attr_reader :active_contacts
    # @return [Integer] Number of contacts pending confirmation
    attr_reader :pending_contacts
    # @return [Integer] Number of invalid contacts
    attr_reader :invalid_contacts
    # @return [Integer] Number of unsubscribed contacts
    attr_reader :unsubscribed_contacts
    # @return [Integer] Number of flagged contacts
    attr_reader :flagged_contacts
    # @return [Integer] Number of deleted contacts
    attr_reader :deleted_contacts
    # @return [Integer] Total number of emails sent
    attr_reader :sent_emails
    # @return [Float] Percentage of delivered emails opened
    attr_reader :open_rate
    # @return [Float] Percentage of emails that bounced
    attr_reader :bounce_rate
    # @return [Float] Percentage of delivered emails clicked
    attr_reader :click_rate
    # @return [Float] Percentage of opened emails clicked
    attr_reader :clickthru_rate
    # @return [Float] Percentage of unsubscribes
    attr_reader :unsubscribe_rate
    # @return [Float] Percentage of spam complaints
    attr_reader :spam_rate
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param active_contacts [Integer] Number of active contacts
    # @param pending_contacts [Integer] Number of contacts pending confirmation
    # @param invalid_contacts [Integer] Number of invalid contacts
    # @param unsubscribed_contacts [Integer] Number of unsubscribed contacts
    # @param flagged_contacts [Integer] Number of flagged contacts
    # @param deleted_contacts [Integer] Number of deleted contacts
    # @param sent_emails [Integer] Total number of emails sent
    # @param open_rate [Float] Percentage of delivered emails opened
    # @param bounce_rate [Float] Percentage of emails that bounced
    # @param click_rate [Float] Percentage of delivered emails clicked
    # @param clickthru_rate [Float] Percentage of opened emails clicked
    # @param unsubscribe_rate [Float] Percentage of unsubscribes
    # @param spam_rate [Float] Percentage of spam complaints
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ListStatResponse]
    def initialize(active_contacts:, pending_contacts:, invalid_contacts:, unsubscribed_contacts:, flagged_contacts:,
                   deleted_contacts:, sent_emails:, open_rate:, bounce_rate:, click_rate:, clickthru_rate:, unsubscribe_rate:, spam_rate:, additional_properties: nil)
      @active_contacts = active_contacts
      @pending_contacts = pending_contacts
      @invalid_contacts = invalid_contacts
      @unsubscribed_contacts = unsubscribed_contacts
      @flagged_contacts = flagged_contacts
      @deleted_contacts = deleted_contacts
      @sent_emails = sent_emails
      @open_rate = open_rate
      @bounce_rate = bounce_rate
      @click_rate = click_rate
      @clickthru_rate = clickthru_rate
      @unsubscribe_rate = unsubscribe_rate
      @spam_rate = spam_rate
      @additional_properties = additional_properties
      @_field_set = {
        "active_contacts": active_contacts,
        "pending_contacts": pending_contacts,
        "invalid_contacts": invalid_contacts,
        "unsubscribed_contacts": unsubscribed_contacts,
        "flagged_contacts": flagged_contacts,
        "deleted_contacts": deleted_contacts,
        "sent_emails": sent_emails,
        "open_rate": open_rate,
        "bounce_rate": bounce_rate,
        "click_rate": click_rate,
        "clickthru_rate": clickthru_rate,
        "unsubscribe_rate": unsubscribe_rate,
        "spam_rate": spam_rate
      }
    end

    # Deserialize a JSON object to an instance of ListStatResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ListStatResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      active_contacts = struct["active_contacts"]
      pending_contacts = struct["pending_contacts"]
      invalid_contacts = struct["invalid_contacts"]
      unsubscribed_contacts = struct["unsubscribed_contacts"]
      flagged_contacts = struct["flagged_contacts"]
      deleted_contacts = struct["deleted_contacts"]
      sent_emails = struct["sent_emails"]
      open_rate = struct["open_rate"]
      bounce_rate = struct["bounce_rate"]
      click_rate = struct["click_rate"]
      clickthru_rate = struct["clickthru_rate"]
      unsubscribe_rate = struct["unsubscribe_rate"]
      spam_rate = struct["spam_rate"]
      new(
        active_contacts: active_contacts,
        pending_contacts: pending_contacts,
        invalid_contacts: invalid_contacts,
        unsubscribed_contacts: unsubscribed_contacts,
        flagged_contacts: flagged_contacts,
        deleted_contacts: deleted_contacts,
        sent_emails: sent_emails,
        open_rate: open_rate,
        bounce_rate: bounce_rate,
        click_rate: click_rate,
        clickthru_rate: clickthru_rate,
        unsubscribe_rate: unsubscribe_rate,
        spam_rate: spam_rate,
        additional_properties: struct
      )
    end

    # Serialize an instance of ListStatResponse to a JSON object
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
      obj.pending_contacts.is_a?(Integer) != false || raise("Passed value for field obj.pending_contacts is not the expected type, validation failed.")
      obj.invalid_contacts.is_a?(Integer) != false || raise("Passed value for field obj.invalid_contacts is not the expected type, validation failed.")
      obj.unsubscribed_contacts.is_a?(Integer) != false || raise("Passed value for field obj.unsubscribed_contacts is not the expected type, validation failed.")
      obj.flagged_contacts.is_a?(Integer) != false || raise("Passed value for field obj.flagged_contacts is not the expected type, validation failed.")
      obj.deleted_contacts.is_a?(Integer) != false || raise("Passed value for field obj.deleted_contacts is not the expected type, validation failed.")
      obj.sent_emails.is_a?(Integer) != false || raise("Passed value for field obj.sent_emails is not the expected type, validation failed.")
      obj.open_rate.is_a?(Float) != false || raise("Passed value for field obj.open_rate is not the expected type, validation failed.")
      obj.bounce_rate.is_a?(Float) != false || raise("Passed value for field obj.bounce_rate is not the expected type, validation failed.")
      obj.click_rate.is_a?(Float) != false || raise("Passed value for field obj.click_rate is not the expected type, validation failed.")
      obj.clickthru_rate.is_a?(Float) != false || raise("Passed value for field obj.clickthru_rate is not the expected type, validation failed.")
      obj.unsubscribe_rate.is_a?(Float) != false || raise("Passed value for field obj.unsubscribe_rate is not the expected type, validation failed.")
      obj.spam_rate.is_a?(Float) != false || raise("Passed value for field obj.spam_rate is not the expected type, validation failed.")
    end
  end
end
