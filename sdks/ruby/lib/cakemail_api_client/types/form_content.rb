# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class FormContent
    # @return [String] The HTML content representing the form that can be embedded on a website
    attr_reader :embedded
    # @return [String] The HTML content representing the hosted version of the form
    attr_reader :linked
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param embedded [String] The HTML content representing the form that can be embedded on a website
    # @param linked [String] The HTML content representing the hosted version of the form
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::FormContent]
    def initialize(embedded: OMIT, linked: OMIT, additional_properties: nil)
      @embedded = embedded if embedded != OMIT
      @linked = linked if linked != OMIT
      @additional_properties = additional_properties
      @_field_set = { "embedded": embedded, "linked": linked }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of FormContent
    #
    # @param json_object [String]
    # @return [CakemailApiClient::FormContent]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      embedded = struct["embedded"]
      linked = struct["linked"]
      new(
        embedded: embedded,
        linked: linked,
        additional_properties: struct
      )
    end

    # Serialize an instance of FormContent to a JSON object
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
      obj.embedded&.is_a?(String) != false || raise("Passed value for field obj.embedded is not the expected type, validation failed.")
      obj.linked&.is_a?(String) != false || raise("Passed value for field obj.linked is not the expected type, validation failed.")
    end
  end
end
