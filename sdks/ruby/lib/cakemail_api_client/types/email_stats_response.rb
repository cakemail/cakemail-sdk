# frozen_string_literal: true

require_relative "email_stat_response"
require "ostruct"
require "json"

module CakemailApiClient
  class EmailStatsResponse
    # @return [Array<CakemailApiClient::EmailStatResponse>] Email statistics per date
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param data [Array<CakemailApiClient::EmailStatResponse>] Email statistics per date
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailStatsResponse]
    def initialize(data:, additional_properties: nil)
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "data": data }
    end

    # Deserialize a JSON object to an instance of EmailStatsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailStatsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      data = parsed_json["data"]&.map do |v|
        v = v.to_json
        CakemailApiClient::EmailStatResponse.from_json(json_object: v)
      end
      new(data: data, additional_properties: struct)
    end

    # Serialize an instance of EmailStatsResponse to a JSON object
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
      obj.data.is_a?(Array) != false || raise("Passed value for field obj.data is not the expected type, validation failed.")
    end
  end
end
