# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class UnauthorizedMessage
    # @return [Integer]
    attr_reader :code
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

    # @param code [Integer]
    # @param msg [String]
    # @param type [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UnauthorizedMessage]
    def initialize(msg:, code: OMIT, type: OMIT, additional_properties: nil)
      @code = code if code != OMIT
      @msg = msg
      @type = type if type != OMIT
      @additional_properties = additional_properties
      @_field_set = { "code": code, "msg": msg, "type": type }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UnauthorizedMessage
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UnauthorizedMessage]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      code = struct["code"]
      msg = struct["msg"]
      type = struct["type"]
      new(
        code: code,
        msg: msg,
        type: type,
        additional_properties: struct
      )
    end

    # Serialize an instance of UnauthorizedMessage to a JSON object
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
      obj.code&.is_a?(Integer) != false || raise("Passed value for field obj.code is not the expected type, validation failed.")
      obj.msg.is_a?(String) != false || raise("Passed value for field obj.msg is not the expected type, validation failed.")
      obj.type&.is_a?(String) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
    end
  end
end
