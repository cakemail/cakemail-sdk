# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class RenderCampaignFullResponse
    # @return [String]
    attr_reader :html
    # @return [String]
    attr_reader :text
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param html [String]
    # @param text [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::RenderCampaignFullResponse]
    def initialize(html: OMIT, text: OMIT, additional_properties: nil)
      @html = html if html != OMIT
      @text = text if text != OMIT
      @additional_properties = additional_properties
      @_field_set = { "html": html, "text": text }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of RenderCampaignFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::RenderCampaignFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      html = struct["html"]
      text = struct["text"]
      new(
        html: html,
        text: text,
        additional_properties: struct
      )
    end

    # Serialize an instance of RenderCampaignFullResponse to a JSON object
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
      obj.html&.is_a?(String) != false || raise("Passed value for field obj.html is not the expected type, validation failed.")
      obj.text&.is_a?(String) != false || raise("Passed value for field obj.text is not the expected type, validation failed.")
    end
  end
end
