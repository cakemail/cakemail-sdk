# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class TemplateSharingSummaryResponse
    # @return [Boolean]
    attr_reader :shared
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param shared [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TemplateSharingSummaryResponse]
    def initialize(shared: OMIT, additional_properties: nil)
      @shared = shared if shared != OMIT
      @additional_properties = additional_properties
      @_field_set = { "shared": shared }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of TemplateSharingSummaryResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TemplateSharingSummaryResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      shared = struct["shared"]
      new(shared: shared, additional_properties: struct)
    end

    # Serialize an instance of TemplateSharingSummaryResponse to a JSON object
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
      obj.shared&.is_a?(Boolean) != false || raise("Passed value for field obj.shared is not the expected type, validation failed.")
    end
  end
end
