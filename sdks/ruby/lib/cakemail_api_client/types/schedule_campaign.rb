# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ScheduleCampaign
    # @return [Integer] A UNIX timestamp in the future
    attr_reader :date
    # @return [Boolean] Required to be true if the html message is empty
    attr_reader :html_empty
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param date [Integer] A UNIX timestamp in the future
    # @param html_empty [Boolean] Required to be true if the html message is empty
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ScheduleCampaign]
    def initialize(date: OMIT, html_empty: OMIT, additional_properties: nil)
      @date = date if date != OMIT
      @html_empty = html_empty if html_empty != OMIT
      @additional_properties = additional_properties
      @_field_set = { "date": date, "html_empty": html_empty }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ScheduleCampaign
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ScheduleCampaign]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      date = struct["date"]
      html_empty = struct["html_empty"]
      new(
        date: date,
        html_empty: html_empty,
        additional_properties: struct
      )
    end

    # Serialize an instance of ScheduleCampaign to a JSON object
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
      obj.date&.is_a?(Integer) != false || raise("Passed value for field obj.date is not the expected type, validation failed.")
      obj.html_empty&.is_a?(Boolean) != false || raise("Passed value for field obj.html_empty is not the expected type, validation failed.")
    end
  end
end
