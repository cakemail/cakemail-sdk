# frozen_string_literal: true

require_relative "pagination_with_cursor"
require_relative "campaign_log_response"
require "ostruct"
require "json"

module CakemailApiClient
  class CampaignLogsResponse
    # @return [CakemailApiClient::PaginationWithCursor] Pagination details
    attr_reader :pagination
    # @return [Array<CakemailApiClient::CampaignLogResponse>] List of campaign log entries
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param pagination [CakemailApiClient::PaginationWithCursor] Pagination details
    # @param data [Array<CakemailApiClient::CampaignLogResponse>] List of campaign log entries
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CampaignLogsResponse]
    def initialize(pagination:, data:, additional_properties: nil)
      @pagination = pagination
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "pagination": pagination, "data": data }
    end

    # Deserialize a JSON object to an instance of CampaignLogsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CampaignLogsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      if parsed_json["pagination"].nil?
        pagination = nil
      else
        pagination = parsed_json["pagination"].to_json
        pagination = CakemailApiClient::PaginationWithCursor.from_json(json_object: pagination)
      end
      data = parsed_json["data"]&.map do |v|
        v = v.to_json
        CakemailApiClient::CampaignLogResponse.from_json(json_object: v)
      end
      new(
        pagination: pagination,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of CampaignLogsResponse to a JSON object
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
      CakemailApiClient::PaginationWithCursor.validate_raw(obj: obj.pagination)
      obj.data.is_a?(Array) != false || raise("Passed value for field obj.data is not the expected type, validation failed.")
    end
  end
end
