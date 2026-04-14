# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class PatchTracking
    # @return [Boolean] Enable the tracking of opens (only available for the HTML version)
    attr_reader :opens
    # @return [Boolean] Enable the tracking of link clicks in the HTML version
    attr_reader :clicks_html
    # @return [Boolean] Enable the tracking of link clicks in the text version
    attr_reader :clicks_text
    # @return [String] Append additional tracking parameters on all link (should be URL encoded)
    attr_reader :additional_params
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param opens [Boolean] Enable the tracking of opens (only available for the HTML version)
    # @param clicks_html [Boolean] Enable the tracking of link clicks in the HTML version
    # @param clicks_text [Boolean] Enable the tracking of link clicks in the text version
    # @param additional_params [String] Append additional tracking parameters on all link (should be URL encoded)
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::PatchTracking]
    def initialize(opens: OMIT, clicks_html: OMIT, clicks_text: OMIT, additional_params: OMIT,
                   additional_properties: nil)
      @opens = opens if opens != OMIT
      @clicks_html = clicks_html if clicks_html != OMIT
      @clicks_text = clicks_text if clicks_text != OMIT
      @additional_params = additional_params if additional_params != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "opens": opens,
        "clicks_html": clicks_html,
        "clicks_text": clicks_text,
        "additional_params": additional_params
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of PatchTracking
    #
    # @param json_object [String]
    # @return [CakemailApiClient::PatchTracking]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      opens = struct["opens"]
      clicks_html = struct["clicks_html"]
      clicks_text = struct["clicks_text"]
      additional_params = struct["additional_params"]
      new(
        opens: opens,
        clicks_html: clicks_html,
        clicks_text: clicks_text,
        additional_params: additional_params,
        additional_properties: struct
      )
    end

    # Serialize an instance of PatchTracking to a JSON object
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
      obj.opens&.is_a?(Boolean) != false || raise("Passed value for field obj.opens is not the expected type, validation failed.")
      obj.clicks_html&.is_a?(Boolean) != false || raise("Passed value for field obj.clicks_html is not the expected type, validation failed.")
      obj.clicks_text&.is_a?(Boolean) != false || raise("Passed value for field obj.clicks_text is not the expected type, validation failed.")
      obj.additional_params&.is_a?(String) != false || raise("Passed value for field obj.additional_params is not the expected type, validation failed.")
    end
  end
end
