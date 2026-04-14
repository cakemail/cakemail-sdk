# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class FormUrlsResponse
    # @return [String] URL for the linked version of the form
    attr_reader :linked
    # @return [String] URL for the embedded version of the form
    attr_reader :embedded
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param linked [String] URL for the linked version of the form
    # @param embedded [String] URL for the embedded version of the form
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::FormUrlsResponse]
    def initialize(linked: OMIT, embedded: OMIT, additional_properties: nil)
      @linked = linked if linked != OMIT
      @embedded = embedded if embedded != OMIT
      @additional_properties = additional_properties
      @_field_set = { "linked": linked, "embedded": embedded }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of FormUrlsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::FormUrlsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      linked = struct["linked"]
      embedded = struct["embedded"]
      new(
        linked: linked,
        embedded: embedded,
        additional_properties: struct
      )
    end

    # Serialize an instance of FormUrlsResponse to a JSON object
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
      obj.linked&.is_a?(String) != false || raise("Passed value for field obj.linked is not the expected type, validation failed.")
      obj.embedded&.is_a?(String) != false || raise("Passed value for field obj.embedded is not the expected type, validation failed.")
    end
  end
end
