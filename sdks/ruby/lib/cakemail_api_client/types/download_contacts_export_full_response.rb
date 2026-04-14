# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class DownloadContactsExportFullResponse
    # @return [Integer] Unix timestamp when the download URL expires
    attr_reader :expires_on
    # @return [String] Temporary URL to download the export file
    attr_reader :url
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param expires_on [Integer] Unix timestamp when the download URL expires
    # @param url [String] Temporary URL to download the export file
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DownloadContactsExportFullResponse]
    def initialize(expires_on:, url:, additional_properties: nil)
      @expires_on = expires_on
      @url = url
      @additional_properties = additional_properties
      @_field_set = { "expires_on": expires_on, "url": url }
    end

    # Deserialize a JSON object to an instance of DownloadContactsExportFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DownloadContactsExportFullResponse]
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

    # Serialize an instance of DownloadContactsExportFullResponse to a JSON object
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
