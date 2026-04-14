# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ListPagesResponse
    # @return [String] Hosted opt-in confirmation page URL
    attr_reader :opt_in
    # @return [String] Hosted opt-out confirmation page URL
    attr_reader :opt_out
    # @return [String] Hosted subscribe page URL
    attr_reader :subscribe
    # @return [String] Hosted unsubscribe page URL
    attr_reader :unsubscribe
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param opt_in [String] Hosted opt-in confirmation page URL
    # @param opt_out [String] Hosted opt-out confirmation page URL
    # @param subscribe [String] Hosted subscribe page URL
    # @param unsubscribe [String] Hosted unsubscribe page URL
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ListPagesResponse]
    def initialize(opt_in: OMIT, opt_out: OMIT, subscribe: OMIT, unsubscribe: OMIT, additional_properties: nil)
      @opt_in = opt_in if opt_in != OMIT
      @opt_out = opt_out if opt_out != OMIT
      @subscribe = subscribe if subscribe != OMIT
      @unsubscribe = unsubscribe if unsubscribe != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "opt_in": opt_in,
        "opt_out": opt_out,
        "subscribe": subscribe,
        "unsubscribe": unsubscribe
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ListPagesResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ListPagesResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      opt_in = struct["opt_in"]
      opt_out = struct["opt_out"]
      subscribe = struct["subscribe"]
      unsubscribe = struct["unsubscribe"]
      new(
        opt_in: opt_in,
        opt_out: opt_out,
        subscribe: subscribe,
        unsubscribe: unsubscribe,
        additional_properties: struct
      )
    end

    # Serialize an instance of ListPagesResponse to a JSON object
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
      obj.opt_in&.is_a?(String) != false || raise("Passed value for field obj.opt_in is not the expected type, validation failed.")
      obj.opt_out&.is_a?(String) != false || raise("Passed value for field obj.opt_out is not the expected type, validation failed.")
      obj.subscribe&.is_a?(String) != false || raise("Passed value for field obj.subscribe is not the expected type, validation failed.")
      obj.unsubscribe&.is_a?(String) != false || raise("Passed value for field obj.unsubscribe is not the expected type, validation failed.")
    end
  end
end
