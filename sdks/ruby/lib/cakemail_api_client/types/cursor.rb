# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class Cursor
    # @return [String] Previous page cursor token
    attr_reader :previous
    # @return [String] Next page cursor token
    attr_reader :next_
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param previous [String] Previous page cursor token
    # @param next_ [String] Next page cursor token
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::Cursor]
    def initialize(previous: OMIT, next_: OMIT, additional_properties: nil)
      @previous = previous if previous != OMIT
      @next_ = next_ if next_ != OMIT
      @additional_properties = additional_properties
      @_field_set = { "previous": previous, "next": next_ }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of Cursor
    #
    # @param json_object [String]
    # @return [CakemailApiClient::Cursor]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      previous = struct["previous"]
      next_ = struct["next"]
      new(
        previous: previous,
        next_: next_,
        additional_properties: struct
      )
    end

    # Serialize an instance of Cursor to a JSON object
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
      obj.previous&.is_a?(String) != false || raise("Passed value for field obj.previous is not the expected type, validation failed.")
      obj.next_&.is_a?(String) != false || raise("Passed value for field obj.next_ is not the expected type, validation failed.")
    end
  end
end
