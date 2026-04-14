# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ImportContactInvalidCustomAttributeErrorResponse
    # @return [Array<String>]
    attr_reader :loc
    # @return [String]
    attr_reader :msg
    # @return [Integer]
    attr_reader :code
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param loc [Array<String>]
    # @param msg [String]
    # @param code [Integer]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ImportContactInvalidCustomAttributeErrorResponse]
    def initialize(loc:, msg: OMIT, code: OMIT, additional_properties: nil)
      @loc = loc
      @msg = msg if msg != OMIT
      @code = code if code != OMIT
      @additional_properties = additional_properties
      @_field_set = { "loc": loc, "msg": msg, "code": code }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of
    #  ImportContactInvalidCustomAttributeErrorResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ImportContactInvalidCustomAttributeErrorResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      loc = struct["loc"]
      msg = struct["msg"]
      code = struct["code"]
      new(
        loc: loc,
        msg: msg,
        code: code,
        additional_properties: struct
      )
    end

    # Serialize an instance of ImportContactInvalidCustomAttributeErrorResponse to a
    #  JSON object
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
      obj.loc.is_a?(Array) != false || raise("Passed value for field obj.loc is not the expected type, validation failed.")
      obj.msg&.is_a?(String) != false || raise("Passed value for field obj.msg is not the expected type, validation failed.")
      obj.code&.is_a?(Integer) != false || raise("Passed value for field obj.code is not the expected type, validation failed.")
    end
  end
end
