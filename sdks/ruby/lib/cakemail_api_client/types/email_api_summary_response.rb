# frozen_string_literal: true

require_relative "has_more_pagination"
require_relative "filter_parameters"
require_relative "email_api_summary_item"
require "ostruct"
require "json"

module CakemailApiClient
  class EmailApiSummaryResponse
    # @return [CakemailApiClient::HasMorePagination] Pagination details
    attr_reader :pagination
    # @return [CakemailApiClient::FilterParameters] Applied filter parameters
    attr_reader :parameters
    # @return [Array<CakemailApiClient::EmailApiSummaryItem>] List of email summaries
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param pagination [CakemailApiClient::HasMorePagination] Pagination details
    # @param parameters [CakemailApiClient::FilterParameters] Applied filter parameters
    # @param data [Array<CakemailApiClient::EmailApiSummaryItem>] List of email summaries
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailApiSummaryResponse]
    def initialize(pagination:, parameters:, data:, additional_properties: nil)
      @pagination = pagination
      @parameters = parameters
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "pagination": pagination, "parameters": parameters, "data": data }
    end

    # Deserialize a JSON object to an instance of EmailApiSummaryResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailApiSummaryResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      if parsed_json["pagination"].nil?
        pagination = nil
      else
        pagination = parsed_json["pagination"].to_json
        pagination = CakemailApiClient::HasMorePagination.from_json(json_object: pagination)
      end
      if parsed_json["parameters"].nil?
        parameters = nil
      else
        parameters = parsed_json["parameters"].to_json
        parameters = CakemailApiClient::FilterParameters.from_json(json_object: parameters)
      end
      data = parsed_json["data"]&.map do |v|
        v = v.to_json
        CakemailApiClient::EmailApiSummaryItem.from_json(json_object: v)
      end
      new(
        pagination: pagination,
        parameters: parameters,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailApiSummaryResponse to a JSON object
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
      CakemailApiClient::HasMorePagination.validate_raw(obj: obj.pagination)
      CakemailApiClient::FilterParameters.validate_raw(obj: obj.parameters)
      obj.data.is_a?(Array) != false || raise("Passed value for field obj.data is not the expected type, validation failed.")
    end
  end
end
