# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class BadRequestMessage
    # @return [Array<String>]
    attr_reader :loc
    # @return [String]
    attr_reader :msg
    # @return [String]
    attr_reader :type
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param loc [Array<String>]
    # @param msg [String]
    # @param type [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::BadRequestMessage]
    def initialize(msg:, loc: OMIT, type: OMIT, additional_properties: nil)
      @loc = loc if loc != OMIT
      @msg = msg
      @type = type if type != OMIT
      @additional_properties = additional_properties
      @_field_set = { "loc": loc, "msg": msg, "type": type }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of BadRequestMessage
    #
    # @param json_object [String]
    # @return [CakemailApiClient::BadRequestMessage]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      loc = struct["loc"]
      msg = struct["msg"]
      type = struct["type"]
      new(
        loc: loc,
        msg: msg,
        type: type,
        additional_properties: struct
      )
    end

    # Serialize an instance of BadRequestMessage to a JSON object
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
      obj.loc&.is_a?(Array) != false || raise("Passed value for field obj.loc is not the expected type, validation failed.")
      obj.msg.is_a?(String) != false || raise("Passed value for field obj.msg is not the expected type, validation failed.")
      obj.type&.is_a?(String) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
    end
  end
end
