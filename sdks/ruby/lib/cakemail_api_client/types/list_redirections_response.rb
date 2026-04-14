# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ListRedirectionsResponse
    # @return [String] Redirect URL after single opt-in
    attr_reader :after_opt_in
    # @return [String] Redirect URL after double opt-in confirmation
    attr_reader :after_double_opt_in
    # @return [String] Redirect URL after opt-out
    attr_reader :after_opt_out
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param after_opt_in [String] Redirect URL after single opt-in
    # @param after_double_opt_in [String] Redirect URL after double opt-in confirmation
    # @param after_opt_out [String] Redirect URL after opt-out
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ListRedirectionsResponse]
    def initialize(after_opt_in: OMIT, after_double_opt_in: OMIT, after_opt_out: OMIT, additional_properties: nil)
      @after_opt_in = after_opt_in if after_opt_in != OMIT
      @after_double_opt_in = after_double_opt_in if after_double_opt_in != OMIT
      @after_opt_out = after_opt_out if after_opt_out != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "after_opt_in": after_opt_in,
        "after_double_opt_in": after_double_opt_in,
        "after_opt_out": after_opt_out
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ListRedirectionsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ListRedirectionsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      after_opt_in = struct["after_opt_in"]
      after_double_opt_in = struct["after_double_opt_in"]
      after_opt_out = struct["after_opt_out"]
      new(
        after_opt_in: after_opt_in,
        after_double_opt_in: after_double_opt_in,
        after_opt_out: after_opt_out,
        additional_properties: struct
      )
    end

    # Serialize an instance of ListRedirectionsResponse to a JSON object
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
      obj.after_opt_in&.is_a?(String) != false || raise("Passed value for field obj.after_opt_in is not the expected type, validation failed.")
      obj.after_double_opt_in&.is_a?(String) != false || raise("Passed value for field obj.after_double_opt_in is not the expected type, validation failed.")
      obj.after_opt_out&.is_a?(String) != false || raise("Passed value for field obj.after_opt_out is not the expected type, validation failed.")
    end
  end
end
