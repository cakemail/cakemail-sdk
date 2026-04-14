# frozen_string_literal: true

require_relative "validation_error"
require "ostruct"
require "json"

module CakemailApiClient
  class HttpValidationError
    # @return [Array<CakemailApiClient::ValidationError>]
    attr_reader :detail
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param detail [Array<CakemailApiClient::ValidationError>]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::HttpValidationError]
    def initialize(detail: OMIT, additional_properties: nil)
      @detail = detail if detail != OMIT
      @additional_properties = additional_properties
      @_field_set = { "detail": detail }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of HttpValidationError
    #
    # @param json_object [String]
    # @return [CakemailApiClient::HttpValidationError]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      detail = parsed_json["detail"]&.map do |v|
        v = v.to_json
        CakemailApiClient::ValidationError.from_json(json_object: v)
      end
      new(detail: detail, additional_properties: struct)
    end

    # Serialize an instance of HttpValidationError to a JSON object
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
      obj.detail&.is_a?(Array) != false || raise("Passed value for field obj.detail is not the expected type, validation failed.")
    end
  end
end
