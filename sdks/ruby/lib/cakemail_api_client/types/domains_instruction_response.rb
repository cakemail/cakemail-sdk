# frozen_string_literal: true

require_relative "domain_instruction_response"
require "ostruct"
require "json"

module CakemailApiClient
  class DomainsInstructionResponse
    # @return [Array<CakemailApiClient::DomainInstructionResponse>]
    attr_reader :bounce
    # @return [Array<CakemailApiClient::DomainInstructionResponse>]
    attr_reader :tracking
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param bounce [Array<CakemailApiClient::DomainInstructionResponse>]
    # @param tracking [Array<CakemailApiClient::DomainInstructionResponse>]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DomainsInstructionResponse]
    def initialize(bounce:, tracking:, additional_properties: nil)
      @bounce = bounce
      @tracking = tracking
      @additional_properties = additional_properties
      @_field_set = { "bounce": bounce, "tracking": tracking }
    end

    # Deserialize a JSON object to an instance of DomainsInstructionResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DomainsInstructionResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      bounce = parsed_json["bounce"]&.map do |v|
        v = v.to_json
        CakemailApiClient::DomainInstructionResponse.from_json(json_object: v)
      end
      tracking = parsed_json["tracking"]&.map do |v|
        v = v.to_json
        CakemailApiClient::DomainInstructionResponse.from_json(json_object: v)
      end
      new(
        bounce: bounce,
        tracking: tracking,
        additional_properties: struct
      )
    end

    # Serialize an instance of DomainsInstructionResponse to a JSON object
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
      obj.bounce.is_a?(Array) != false || raise("Passed value for field obj.bounce is not the expected type, validation failed.")
      obj.tracking.is_a?(Array) != false || raise("Passed value for field obj.tracking is not the expected type, validation failed.")
    end
  end
end
