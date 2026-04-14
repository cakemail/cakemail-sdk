# frozen_string_literal: true

require_relative "email_api_stats_interval_response_interval_start"
require_relative "email_api_stats_interval_response_interval_end"
require "ostruct"
require "json"

module CakemailApiClient
  class EmailApiStatsIntervalResponse
    # @return [CakemailApiClient::EmailApiStatsIntervalResponseIntervalStart] Start of the interval
    attr_reader :interval_start
    # @return [CakemailApiClient::EmailApiStatsIntervalResponseIntervalEnd] End of the interval
    attr_reader :interval_end
    # @return [Integer] Number of emails submitted
    attr_reader :submitted
    # @return [Integer] Number of emails rejected
    attr_reader :rejected
    # @return [Integer] Number of emails that errored
    attr_reader :error
    # @return [Integer] Number of emails queued for delivery
    attr_reader :queued
    # @return [Integer] Number of emails processed
    attr_reader :processed
    # @return [Integer] Number of emails delivered
    attr_reader :delivered
    # @return [Integer] Number of emails opened at least once
    attr_reader :unique_open
    # @return [Integer] Number of emails clicked at least once
    attr_reader :unique_click
    # @return [Integer] Total number of email opens
    attr_reader :open
    # @return [Integer] Total number of link clicks
    attr_reader :click
    # @return [Integer] Total number of bounced emails
    attr_reader :bounce
    # @return [Integer] Number of hard bounces
    attr_reader :hard_bounce
    # @return [Integer] Number of soft bounces
    attr_reader :soft_bounce
    # @return [Integer] Number of spam complaints
    attr_reader :spam
    # @return [Integer] Number of unsubscribes
    attr_reader :unsubscribe
    # @return [Integer] Number of global unsubscribes
    attr_reader :global_unsubscribe
    # @return [Float] Percentage of unique opens
    attr_reader :unique_open_rate
    # @return [Float] Percentage of unique clicks
    attr_reader :unique_click_rate
    # @return [Float] Percentage of email opens
    attr_reader :open_rate
    # @return [Float] Percentage of emails clicked
    attr_reader :click_rate
    # @return [Float] Percentage of opened emails clicked
    attr_reader :clickthru_rate
    # @return [Float] Percentage of emails delivered
    attr_reader :delivery_rate
    # @return [Float] Percentage of emails that errored
    attr_reader :error_rate
    # @return [Float] Percentage of emails rejected
    attr_reader :reject_rate
    # @return [Float] Percentage of emails that bounced
    attr_reader :bounce_rate
    # @return [Float] Percentage of global unsubscribes
    attr_reader :global_unsubscribe_rate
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

    # @param interval_start [CakemailApiClient::EmailApiStatsIntervalResponseIntervalStart] Start of the interval
    # @param interval_end [CakemailApiClient::EmailApiStatsIntervalResponseIntervalEnd] End of the interval
    # @param submitted [Integer] Number of emails submitted
    # @param rejected [Integer] Number of emails rejected
    # @param error [Integer] Number of emails that errored
    # @param queued [Integer] Number of emails queued for delivery
    # @param processed [Integer] Number of emails processed
    # @param delivered [Integer] Number of emails delivered
    # @param unique_open [Integer] Number of emails opened at least once
    # @param unique_click [Integer] Number of emails clicked at least once
    # @param open [Integer] Total number of email opens
    # @param click [Integer] Total number of link clicks
    # @param bounce [Integer] Total number of bounced emails
    # @param hard_bounce [Integer] Number of hard bounces
    # @param soft_bounce [Integer] Number of soft bounces
    # @param spam [Integer] Number of spam complaints
    # @param unsubscribe [Integer] Number of unsubscribes
    # @param global_unsubscribe [Integer] Number of global unsubscribes
    # @param unique_open_rate [Float] Percentage of unique opens
    # @param unique_click_rate [Float] Percentage of unique clicks
    # @param open_rate [Float] Percentage of email opens
    # @param click_rate [Float] Percentage of emails clicked
    # @param clickthru_rate [Float] Percentage of opened emails clicked
    # @param delivery_rate [Float] Percentage of emails delivered
    # @param error_rate [Float] Percentage of emails that errored
    # @param reject_rate [Float] Percentage of emails rejected
    # @param bounce_rate [Float] Percentage of emails that bounced
    # @param global_unsubscribe_rate [Float] Percentage of global unsubscribes
    # @param unsubscribe_rate [Float] Percentage of unsubscribes
    # @param spam_rate [Float] Percentage of spam complaints
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailApiStatsIntervalResponse]
    def initialize(interval_start:, interval_end:, submitted:, rejected:, error:, queued:, processed:, delivered:,
                   unique_open:, unique_click:, open:, click:, bounce:, hard_bounce:, soft_bounce:, spam:, unsubscribe:, global_unsubscribe:, unique_open_rate:, unique_click_rate:, open_rate:, click_rate:, clickthru_rate:, delivery_rate:, error_rate:, reject_rate:, bounce_rate:, global_unsubscribe_rate:, unsubscribe_rate:, spam_rate:, additional_properties: nil)
      @interval_start = interval_start
      @interval_end = interval_end
      @submitted = submitted
      @rejected = rejected
      @error = error
      @queued = queued
      @processed = processed
      @delivered = delivered
      @unique_open = unique_open
      @unique_click = unique_click
      @open = open
      @click = click
      @bounce = bounce
      @hard_bounce = hard_bounce
      @soft_bounce = soft_bounce
      @spam = spam
      @unsubscribe = unsubscribe
      @global_unsubscribe = global_unsubscribe
      @unique_open_rate = unique_open_rate
      @unique_click_rate = unique_click_rate
      @open_rate = open_rate
      @click_rate = click_rate
      @clickthru_rate = clickthru_rate
      @delivery_rate = delivery_rate
      @error_rate = error_rate
      @reject_rate = reject_rate
      @bounce_rate = bounce_rate
      @global_unsubscribe_rate = global_unsubscribe_rate
      @unsubscribe_rate = unsubscribe_rate
      @spam_rate = spam_rate
      @additional_properties = additional_properties
      @_field_set = {
        "interval_start": interval_start,
        "interval_end": interval_end,
        "submitted": submitted,
        "rejected": rejected,
        "error": error,
        "queued": queued,
        "processed": processed,
        "delivered": delivered,
        "unique_open": unique_open,
        "unique_click": unique_click,
        "open": open,
        "click": click,
        "bounce": bounce,
        "hard_bounce": hard_bounce,
        "soft_bounce": soft_bounce,
        "spam": spam,
        "unsubscribe": unsubscribe,
        "global_unsubscribe": global_unsubscribe,
        "unique_open_rate": unique_open_rate,
        "unique_click_rate": unique_click_rate,
        "open_rate": open_rate,
        "click_rate": click_rate,
        "clickthru_rate": clickthru_rate,
        "delivery_rate": delivery_rate,
        "error_rate": error_rate,
        "reject_rate": reject_rate,
        "bounce_rate": bounce_rate,
        "global_unsubscribe_rate": global_unsubscribe_rate,
        "unsubscribe_rate": unsubscribe_rate,
        "spam_rate": spam_rate
      }
    end

    # Deserialize a JSON object to an instance of EmailApiStatsIntervalResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailApiStatsIntervalResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      if parsed_json["interval_start"].nil?
        interval_start = nil
      else
        interval_start = parsed_json["interval_start"].to_json
        interval_start = CakemailApiClient::EmailApiStatsIntervalResponseIntervalStart.from_json(json_object: interval_start)
      end
      if parsed_json["interval_end"].nil?
        interval_end = nil
      else
        interval_end = parsed_json["interval_end"].to_json
        interval_end = CakemailApiClient::EmailApiStatsIntervalResponseIntervalEnd.from_json(json_object: interval_end)
      end
      submitted = struct["submitted"]
      rejected = struct["rejected"]
      error = struct["error"]
      queued = struct["queued"]
      processed = struct["processed"]
      delivered = struct["delivered"]
      unique_open = struct["unique_open"]
      unique_click = struct["unique_click"]
      open = struct["open"]
      click = struct["click"]
      bounce = struct["bounce"]
      hard_bounce = struct["hard_bounce"]
      soft_bounce = struct["soft_bounce"]
      spam = struct["spam"]
      unsubscribe = struct["unsubscribe"]
      global_unsubscribe = struct["global_unsubscribe"]
      unique_open_rate = struct["unique_open_rate"]
      unique_click_rate = struct["unique_click_rate"]
      open_rate = struct["open_rate"]
      click_rate = struct["click_rate"]
      clickthru_rate = struct["clickthru_rate"]
      delivery_rate = struct["delivery_rate"]
      error_rate = struct["error_rate"]
      reject_rate = struct["reject_rate"]
      bounce_rate = struct["bounce_rate"]
      global_unsubscribe_rate = struct["global_unsubscribe_rate"]
      unsubscribe_rate = struct["unsubscribe_rate"]
      spam_rate = struct["spam_rate"]
      new(
        interval_start: interval_start,
        interval_end: interval_end,
        submitted: submitted,
        rejected: rejected,
        error: error,
        queued: queued,
        processed: processed,
        delivered: delivered,
        unique_open: unique_open,
        unique_click: unique_click,
        open: open,
        click: click,
        bounce: bounce,
        hard_bounce: hard_bounce,
        soft_bounce: soft_bounce,
        spam: spam,
        unsubscribe: unsubscribe,
        global_unsubscribe: global_unsubscribe,
        unique_open_rate: unique_open_rate,
        unique_click_rate: unique_click_rate,
        open_rate: open_rate,
        click_rate: click_rate,
        clickthru_rate: clickthru_rate,
        delivery_rate: delivery_rate,
        error_rate: error_rate,
        reject_rate: reject_rate,
        bounce_rate: bounce_rate,
        global_unsubscribe_rate: global_unsubscribe_rate,
        unsubscribe_rate: unsubscribe_rate,
        spam_rate: spam_rate,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailApiStatsIntervalResponse to a JSON object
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
      CakemailApiClient::EmailApiStatsIntervalResponseIntervalStart.validate_raw(obj: obj.interval_start)
      CakemailApiClient::EmailApiStatsIntervalResponseIntervalEnd.validate_raw(obj: obj.interval_end)
      obj.submitted.is_a?(Integer) != false || raise("Passed value for field obj.submitted is not the expected type, validation failed.")
      obj.rejected.is_a?(Integer) != false || raise("Passed value for field obj.rejected is not the expected type, validation failed.")
      obj.error.is_a?(Integer) != false || raise("Passed value for field obj.error is not the expected type, validation failed.")
      obj.queued.is_a?(Integer) != false || raise("Passed value for field obj.queued is not the expected type, validation failed.")
      obj.processed.is_a?(Integer) != false || raise("Passed value for field obj.processed is not the expected type, validation failed.")
      obj.delivered.is_a?(Integer) != false || raise("Passed value for field obj.delivered is not the expected type, validation failed.")
      obj.unique_open.is_a?(Integer) != false || raise("Passed value for field obj.unique_open is not the expected type, validation failed.")
      obj.unique_click.is_a?(Integer) != false || raise("Passed value for field obj.unique_click is not the expected type, validation failed.")
      obj.open.is_a?(Integer) != false || raise("Passed value for field obj.open is not the expected type, validation failed.")
      obj.click.is_a?(Integer) != false || raise("Passed value for field obj.click is not the expected type, validation failed.")
      obj.bounce.is_a?(Integer) != false || raise("Passed value for field obj.bounce is not the expected type, validation failed.")
      obj.hard_bounce.is_a?(Integer) != false || raise("Passed value for field obj.hard_bounce is not the expected type, validation failed.")
      obj.soft_bounce.is_a?(Integer) != false || raise("Passed value for field obj.soft_bounce is not the expected type, validation failed.")
      obj.spam.is_a?(Integer) != false || raise("Passed value for field obj.spam is not the expected type, validation failed.")
      obj.unsubscribe.is_a?(Integer) != false || raise("Passed value for field obj.unsubscribe is not the expected type, validation failed.")
      obj.global_unsubscribe.is_a?(Integer) != false || raise("Passed value for field obj.global_unsubscribe is not the expected type, validation failed.")
      obj.unique_open_rate.is_a?(Float) != false || raise("Passed value for field obj.unique_open_rate is not the expected type, validation failed.")
      obj.unique_click_rate.is_a?(Float) != false || raise("Passed value for field obj.unique_click_rate is not the expected type, validation failed.")
      obj.open_rate.is_a?(Float) != false || raise("Passed value for field obj.open_rate is not the expected type, validation failed.")
      obj.click_rate.is_a?(Float) != false || raise("Passed value for field obj.click_rate is not the expected type, validation failed.")
      obj.clickthru_rate.is_a?(Float) != false || raise("Passed value for field obj.clickthru_rate is not the expected type, validation failed.")
      obj.delivery_rate.is_a?(Float) != false || raise("Passed value for field obj.delivery_rate is not the expected type, validation failed.")
      obj.error_rate.is_a?(Float) != false || raise("Passed value for field obj.error_rate is not the expected type, validation failed.")
      obj.reject_rate.is_a?(Float) != false || raise("Passed value for field obj.reject_rate is not the expected type, validation failed.")
      obj.bounce_rate.is_a?(Float) != false || raise("Passed value for field obj.bounce_rate is not the expected type, validation failed.")
      obj.global_unsubscribe_rate.is_a?(Float) != false || raise("Passed value for field obj.global_unsubscribe_rate is not the expected type, validation failed.")
      obj.unsubscribe_rate.is_a?(Float) != false || raise("Passed value for field obj.unsubscribe_rate is not the expected type, validation failed.")
      obj.spam_rate.is_a?(Float) != false || raise("Passed value for field obj.spam_rate is not the expected type, validation failed.")
    end
  end
end
