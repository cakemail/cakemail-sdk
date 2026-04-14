# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class InterestFullResponse
    # @return [String] Name of the interest
    attr_reader :name
    # @return [String] URL-friendly alias for the interest
    attr_reader :alias_
    # @return [Integer] Number of contacts with this interest
    attr_reader :usage
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param name [String] Name of the interest
    # @param alias_ [String] URL-friendly alias for the interest
    # @param usage [Integer] Number of contacts with this interest
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::InterestFullResponse]
    def initialize(name:, alias_: OMIT, usage: OMIT, additional_properties: nil)
      @name = name
      @alias_ = alias_ if alias_ != OMIT
      @usage = usage if usage != OMIT
      @additional_properties = additional_properties
      @_field_set = { "name": name, "alias": alias_, "usage": usage }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of InterestFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::InterestFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      name = struct["name"]
      alias_ = struct["alias"]
      usage = struct["usage"]
      new(
        name: name,
        alias_: alias_,
        usage: usage,
        additional_properties: struct
      )
    end

    # Serialize an instance of InterestFullResponse to a JSON object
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
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.alias_&.is_a?(String) != false || raise("Passed value for field obj.alias_ is not the expected type, validation failed.")
      obj.usage&.is_a?(Integer) != false || raise("Passed value for field obj.usage is not the expected type, validation failed.")
    end
  end
end
