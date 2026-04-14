# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class BrowserInfo
    # @return [String] Browser name
    attr_reader :family
    # @return [String] Browser version
    attr_reader :version
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param family [String] Browser name
    # @param version [String] Browser version
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::BrowserInfo]
    def initialize(family: OMIT, version: OMIT, additional_properties: nil)
      @family = family if family != OMIT
      @version = version if version != OMIT
      @additional_properties = additional_properties
      @_field_set = { "family": family, "version": version }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of BrowserInfo
    #
    # @param json_object [String]
    # @return [CakemailApiClient::BrowserInfo]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      family = struct["family"]
      version = struct["version"]
      new(
        family: family,
        version: version,
        additional_properties: struct
      )
    end

    # Serialize an instance of BrowserInfo to a JSON object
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
      obj.family&.is_a?(String) != false || raise("Passed value for field obj.family is not the expected type, validation failed.")
      obj.version&.is_a?(String) != false || raise("Passed value for field obj.version is not the expected type, validation failed.")
    end
  end
end
