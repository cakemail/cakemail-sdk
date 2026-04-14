# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class InternalServerErrorMessage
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

    # @param msg [String]
    # @param type [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::InternalServerErrorMessage]
    def initialize(msg:, type: OMIT, additional_properties: nil)
      @msg = msg
      @type = type if type != OMIT
      @additional_properties = additional_properties
      @_field_set = { "msg": msg, "type": type }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of InternalServerErrorMessage
    #
    # @param json_object [String]
    # @return [CakemailApiClient::InternalServerErrorMessage]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      msg = struct["msg"]
      type = struct["type"]
      new(
        msg: msg,
        type: type,
        additional_properties: struct
      )
    end

    # Serialize an instance of InternalServerErrorMessage to a JSON object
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
      obj.msg.is_a?(String) != false || raise("Passed value for field obj.msg is not the expected type, validation failed.")
      obj.type&.is_a?(String) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
    end
  end
end
