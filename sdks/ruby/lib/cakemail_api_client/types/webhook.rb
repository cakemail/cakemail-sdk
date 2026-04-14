# frozen_string_literal: true

require_relative "webhook_status"
require_relative "event_type"
require_relative "rate_limit_period"
require "ostruct"
require "json"

module CakemailApiClient
  class Webhook
    # @return [String]
    attr_reader :id
    # @return [CakemailApiClient::WebhookStatus]
    attr_reader :status
    # @return [CakemailApiClient::EventType]
    attr_reader :event
    # @return [String]
    attr_reader :url
    # @return [Integer]
    attr_reader :archived_at
    # @return [Integer]
    attr_reader :rate_limit
    # @return [CakemailApiClient::RateLimitPeriod]
    attr_reader :rate_limit_period
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String]
    # @param status [CakemailApiClient::WebhookStatus]
    # @param event [CakemailApiClient::EventType]
    # @param url [String]
    # @param archived_at [Integer]
    # @param rate_limit [Integer]
    # @param rate_limit_period [CakemailApiClient::RateLimitPeriod]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::Webhook]
    def initialize(id: OMIT, status: OMIT, event: OMIT, url: OMIT, archived_at: OMIT, rate_limit: OMIT,
                   rate_limit_period: OMIT, additional_properties: nil)
      @id = id if id != OMIT
      @status = status if status != OMIT
      @event = event if event != OMIT
      @url = url if url != OMIT
      @archived_at = archived_at if archived_at != OMIT
      @rate_limit = rate_limit if rate_limit != OMIT
      @rate_limit_period = rate_limit_period if rate_limit_period != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "status": status,
        "event": event,
        "url": url,
        "archived_at": archived_at,
        "rate_limit": rate_limit,
        "rate_limit_period": rate_limit_period
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of Webhook
    #
    # @param json_object [String]
    # @return [CakemailApiClient::Webhook]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      status = struct["status"]
      event = struct["event"]
      url = struct["url"]
      archived_at = struct["archived_at"]
      rate_limit = struct["rate_limit"]
      rate_limit_period = struct["rate_limit_period"]
      new(
        id: id,
        status: status,
        event: event,
        url: url,
        archived_at: archived_at,
        rate_limit: rate_limit,
        rate_limit_period: rate_limit_period,
        additional_properties: struct
      )
    end

    # Serialize an instance of Webhook to a JSON object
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
      obj.id&.is_a?(String) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.status&.is_a?(CakemailApiClient::WebhookStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.event&.is_a?(CakemailApiClient::EventType) != false || raise("Passed value for field obj.event is not the expected type, validation failed.")
      obj.url&.is_a?(String) != false || raise("Passed value for field obj.url is not the expected type, validation failed.")
      obj.archived_at&.is_a?(Integer) != false || raise("Passed value for field obj.archived_at is not the expected type, validation failed.")
      obj.rate_limit&.is_a?(Integer) != false || raise("Passed value for field obj.rate_limit is not the expected type, validation failed.")
      obj.rate_limit_period&.is_a?(CakemailApiClient::RateLimitPeriod) != false || raise("Passed value for field obj.rate_limit_period is not the expected type, validation failed.")
    end
  end
end
