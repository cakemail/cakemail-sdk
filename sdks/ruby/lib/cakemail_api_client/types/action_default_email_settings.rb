# frozen_string_literal: true

require_relative "sender"
require "ostruct"
require "json"

module CakemailApiClient
  class ActionDefaultEmailSettings
    # @return [CakemailApiClient::Sender]
    attr_reader :sender
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param sender [CakemailApiClient::Sender]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ActionDefaultEmailSettings]
    def initialize(sender:, additional_properties: nil)
      @sender = sender
      @additional_properties = additional_properties
      @_field_set = { "sender": sender }
    end

    # Deserialize a JSON object to an instance of ActionDefaultEmailSettings
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ActionDefaultEmailSettings]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      if parsed_json["sender"].nil?
        sender = nil
      else
        sender = parsed_json["sender"].to_json
        sender = CakemailApiClient::Sender.from_json(json_object: sender)
      end
      new(sender: sender, additional_properties: struct)
    end

    # Serialize an instance of ActionDefaultEmailSettings to a JSON object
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
      CakemailApiClient::Sender.validate_raw(obj: obj.sender)
    end
  end
end
