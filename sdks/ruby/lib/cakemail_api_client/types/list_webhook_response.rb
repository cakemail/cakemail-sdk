# frozen_string_literal: true

require_relative "list_webhook_action"
require "ostruct"
require "json"

module CakemailApiClient
  class ListWebhookResponse
    # @return [String] Webhook endpoint URL
    attr_reader :url
    # @return [Array<CakemailApiClient::ListWebhookAction>] Events that trigger the webhook
    attr_reader :actions
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param url [String] Webhook endpoint URL
    # @param actions [Array<CakemailApiClient::ListWebhookAction>] Events that trigger the webhook
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ListWebhookResponse]
    def initialize(url: OMIT, actions: OMIT, additional_properties: nil)
      @url = url if url != OMIT
      @actions = actions if actions != OMIT
      @additional_properties = additional_properties
      @_field_set = { "url": url, "actions": actions }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ListWebhookResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ListWebhookResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      url = struct["url"]
      actions = struct["actions"]
      new(
        url: url,
        actions: actions,
        additional_properties: struct
      )
    end

    # Serialize an instance of ListWebhookResponse to a JSON object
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
      obj.url&.is_a?(String) != false || raise("Passed value for field obj.url is not the expected type, validation failed.")
      obj.actions&.is_a?(Array) != false || raise("Passed value for field obj.actions is not the expected type, validation failed.")
    end
  end
end
