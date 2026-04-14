# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class DownloadCampaignsReportsExportFullResponse
    # @return [Integer] Download URL expiration date (Unix time)
    attr_reader :expires_on
    # @return [String] Download URL
    attr_reader :url
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param expires_on [Integer] Download URL expiration date (Unix time)
    # @param url [String] Download URL
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DownloadCampaignsReportsExportFullResponse]
    def initialize(expires_on:, url:, additional_properties: nil)
      @expires_on = expires_on
      @url = url
      @additional_properties = additional_properties
      @_field_set = { "expires_on": expires_on, "url": url }
    end

    # Deserialize a JSON object to an instance of
    #  DownloadCampaignsReportsExportFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DownloadCampaignsReportsExportFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      expires_on = struct["expires_on"]
      url = struct["url"]
      new(
        expires_on: expires_on,
        url: url,
        additional_properties: struct
      )
    end

    # Serialize an instance of DownloadCampaignsReportsExportFullResponse to a JSON
    #  object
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
      obj.expires_on.is_a?(Integer) != false || raise("Passed value for field obj.expires_on is not the expected type, validation failed.")
      obj.url.is_a?(String) != false || raise("Passed value for field obj.url is not the expected type, validation failed.")
    end
  end
end
