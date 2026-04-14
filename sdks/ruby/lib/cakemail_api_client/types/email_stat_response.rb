# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class EmailStatResponse
    # @return [Integer] Date as Unix timestamp
    attr_reader :date
    # @return [Integer] Number of emails sent on this date
    attr_reader :sent_emails
    # @return [Float] Percentage of delivered emails opened
    attr_reader :open_rate
    # @return [Float] Percentage of emails that bounced
    attr_reader :bounce_rate
    # @return [Float] Percentage of delivered emails clicked
    attr_reader :click_rate
    # @return [Float] Percentage of spam complaints
    attr_reader :spam_rate
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param date [Integer] Date as Unix timestamp
    # @param sent_emails [Integer] Number of emails sent on this date
    # @param open_rate [Float] Percentage of delivered emails opened
    # @param bounce_rate [Float] Percentage of emails that bounced
    # @param click_rate [Float] Percentage of delivered emails clicked
    # @param spam_rate [Float] Percentage of spam complaints
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailStatResponse]
    def initialize(date:, sent_emails:, open_rate:, bounce_rate:, click_rate:, spam_rate:, additional_properties: nil)
      @date = date
      @sent_emails = sent_emails
      @open_rate = open_rate
      @bounce_rate = bounce_rate
      @click_rate = click_rate
      @spam_rate = spam_rate
      @additional_properties = additional_properties
      @_field_set = {
        "date": date,
        "sent_emails": sent_emails,
        "open_rate": open_rate,
        "bounce_rate": bounce_rate,
        "click_rate": click_rate,
        "spam_rate": spam_rate
      }
    end

    # Deserialize a JSON object to an instance of EmailStatResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailStatResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      date = struct["date"]
      sent_emails = struct["sent_emails"]
      open_rate = struct["open_rate"]
      bounce_rate = struct["bounce_rate"]
      click_rate = struct["click_rate"]
      spam_rate = struct["spam_rate"]
      new(
        date: date,
        sent_emails: sent_emails,
        open_rate: open_rate,
        bounce_rate: bounce_rate,
        click_rate: click_rate,
        spam_rate: spam_rate,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailStatResponse to a JSON object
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
      obj.date.is_a?(Integer) != false || raise("Passed value for field obj.date is not the expected type, validation failed.")
      obj.sent_emails.is_a?(Integer) != false || raise("Passed value for field obj.sent_emails is not the expected type, validation failed.")
      obj.open_rate.is_a?(Float) != false || raise("Passed value for field obj.open_rate is not the expected type, validation failed.")
      obj.bounce_rate.is_a?(Float) != false || raise("Passed value for field obj.bounce_rate is not the expected type, validation failed.")
      obj.click_rate.is_a?(Float) != false || raise("Passed value for field obj.click_rate is not the expected type, validation failed.")
      obj.spam_rate.is_a?(Float) != false || raise("Passed value for field obj.spam_rate is not the expected type, validation failed.")
    end
  end
end
