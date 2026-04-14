# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class EnhancedFormContent
    # @return [Hash{String => Object}] JSON content of the form
    attr_reader :json
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param json [Hash{String => Object}] JSON content of the form
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EnhancedFormContent]
    def initialize(json: OMIT, additional_properties: nil)
      @json = json if json != OMIT
      @additional_properties = additional_properties
      @_field_set = { "json": json }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of EnhancedFormContent
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EnhancedFormContent]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      json = struct["json"]
      new(json: json, additional_properties: struct)
    end

    # Serialize an instance of EnhancedFormContent to a JSON object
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
      obj.json&.is_a?(Hash) != false || raise("Passed value for field obj.json is not the expected type, validation failed.")
    end
  end
end
