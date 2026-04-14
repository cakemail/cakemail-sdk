# frozen_string_literal: true

require_relative "action_tracking"
require_relative "action_content"
require_relative "sender"
require "ostruct"
require "json"

module CakemailApiClient
  class ActionEmailSettings
    # @return [CakemailApiClient::ActionTracking]
    attr_reader :tracking
    # @return [CakemailApiClient::ActionContent]
    attr_reader :content
    # @return [CakemailApiClient::Sender]
    attr_reader :sender
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param tracking [CakemailApiClient::ActionTracking]
    # @param content [CakemailApiClient::ActionContent]
    # @param sender [CakemailApiClient::Sender]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ActionEmailSettings]
    def initialize(content:, sender:, tracking: OMIT, additional_properties: nil)
      @tracking = tracking if tracking != OMIT
      @content = content
      @sender = sender
      @additional_properties = additional_properties
      @_field_set = { "tracking": tracking, "content": content, "sender": sender }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ActionEmailSettings
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ActionEmailSettings]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      if parsed_json["tracking"].nil?
        tracking = nil
      else
        tracking = parsed_json["tracking"].to_json
        tracking = CakemailApiClient::ActionTracking.from_json(json_object: tracking)
      end
      if parsed_json["content"].nil?
        content = nil
      else
        content = parsed_json["content"].to_json
        content = CakemailApiClient::ActionContent.from_json(json_object: content)
      end
      if parsed_json["sender"].nil?
        sender = nil
      else
        sender = parsed_json["sender"].to_json
        sender = CakemailApiClient::Sender.from_json(json_object: sender)
      end
      new(
        tracking: tracking,
        content: content,
        sender: sender,
        additional_properties: struct
      )
    end

    # Serialize an instance of ActionEmailSettings to a JSON object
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
      obj.tracking.nil? || CakemailApiClient::ActionTracking.validate_raw(obj: obj.tracking)
      CakemailApiClient::ActionContent.validate_raw(obj: obj.content)
      CakemailApiClient::Sender.validate_raw(obj: obj.sender)
    end
  end
end
