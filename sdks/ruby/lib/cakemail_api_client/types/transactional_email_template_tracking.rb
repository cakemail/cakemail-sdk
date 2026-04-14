# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class TransactionalEmailTemplateTracking
    # @return [String] Append additional tracking parameters on all links (should be URL encoded)
    attr_reader :additional_params
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param additional_params [String] Append additional tracking parameters on all links (should be URL encoded)
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TransactionalEmailTemplateTracking]
    def initialize(additional_params: OMIT, additional_properties: nil)
      @additional_params = additional_params if additional_params != OMIT
      @additional_properties = additional_properties
      @_field_set = { "additional_params": additional_params }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of TransactionalEmailTemplateTracking
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TransactionalEmailTemplateTracking]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      additional_params = struct["additional_params"]
      new(additional_params: additional_params, additional_properties: struct)
    end

    # Serialize an instance of TransactionalEmailTemplateTracking to a JSON object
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
      obj.additional_params&.is_a?(String) != false || raise("Passed value for field obj.additional_params is not the expected type, validation failed.")
    end
  end
end
