# frozen_string_literal: true

require_relative "filter_parameters_start_time"
require_relative "filter_parameters_end_time"
require "ostruct"
require "json"

module CakemailApiClient
  class FilterParameters
    # @return [CakemailApiClient::FilterParametersStartTime] Start of the reporting period
    attr_reader :start_time
    # @return [CakemailApiClient::FilterParametersEndTime] End of the reporting period
    attr_reader :end_time
    # @return [String] Time interval for grouping results
    attr_reader :interval
    # @return [String] Data resolution granularity
    attr_reader :resolution
    # @return [Boolean]
    attr_reader :iso_time
    # @return [String] Timezone for date formatting
    attr_reader :timezone
    # @return [Hash{String => Object}] Tag filters applied to the query
    attr_reader :tags
    # @return [Hash{String => Object}] Provider filters applied to the query
    attr_reader :providers
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param start_time [CakemailApiClient::FilterParametersStartTime] Start of the reporting period
    # @param end_time [CakemailApiClient::FilterParametersEndTime] End of the reporting period
    # @param interval [String] Time interval for grouping results
    # @param resolution [String] Data resolution granularity
    # @param iso_time [Boolean]
    # @param timezone [String] Timezone for date formatting
    # @param tags [Hash{String => Object}] Tag filters applied to the query
    # @param providers [Hash{String => Object}] Provider filters applied to the query
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::FilterParameters]
    def initialize(start_time: OMIT, end_time: OMIT, interval: OMIT, resolution: OMIT, iso_time: OMIT, timezone: OMIT,
                   tags: OMIT, providers: OMIT, additional_properties: nil)
      @start_time = start_time if start_time != OMIT
      @end_time = end_time if end_time != OMIT
      @interval = interval if interval != OMIT
      @resolution = resolution if resolution != OMIT
      @iso_time = iso_time if iso_time != OMIT
      @timezone = timezone if timezone != OMIT
      @tags = tags if tags != OMIT
      @providers = providers if providers != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "start_time": start_time,
        "end_time": end_time,
        "interval": interval,
        "resolution": resolution,
        "iso_time": iso_time,
        "timezone": timezone,
        "tags": tags,
        "providers": providers
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of FilterParameters
    #
    # @param json_object [String]
    # @return [CakemailApiClient::FilterParameters]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      if parsed_json["start_time"].nil?
        start_time = nil
      else
        start_time = parsed_json["start_time"].to_json
        start_time = CakemailApiClient::FilterParametersStartTime.from_json(json_object: start_time)
      end
      if parsed_json["end_time"].nil?
        end_time = nil
      else
        end_time = parsed_json["end_time"].to_json
        end_time = CakemailApiClient::FilterParametersEndTime.from_json(json_object: end_time)
      end
      interval = struct["interval"]
      resolution = struct["resolution"]
      iso_time = struct["iso_time"]
      timezone = struct["timezone"]
      tags = struct["tags"]
      providers = struct["providers"]
      new(
        start_time: start_time,
        end_time: end_time,
        interval: interval,
        resolution: resolution,
        iso_time: iso_time,
        timezone: timezone,
        tags: tags,
        providers: providers,
        additional_properties: struct
      )
    end

    # Serialize an instance of FilterParameters to a JSON object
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
      obj.start_time.nil? || CakemailApiClient::FilterParametersStartTime.validate_raw(obj: obj.start_time)
      obj.end_time.nil? || CakemailApiClient::FilterParametersEndTime.validate_raw(obj: obj.end_time)
      obj.interval&.is_a?(String) != false || raise("Passed value for field obj.interval is not the expected type, validation failed.")
      obj.resolution&.is_a?(String) != false || raise("Passed value for field obj.resolution is not the expected type, validation failed.")
      obj.iso_time&.is_a?(Boolean) != false || raise("Passed value for field obj.iso_time is not the expected type, validation failed.")
      obj.timezone&.is_a?(String) != false || raise("Passed value for field obj.timezone is not the expected type, validation failed.")
      obj.tags&.is_a?(Hash) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      obj.providers&.is_a?(Hash) != false || raise("Passed value for field obj.providers is not the expected type, validation failed.")
    end
  end
end
