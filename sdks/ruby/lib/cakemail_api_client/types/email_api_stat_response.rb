# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class EmailApiStatResponse
    # @return [Integer] Number of emails submitted via Email API
    attr_reader :submitted
    # @return [Integer] Number of emails delivered via Email API
    attr_reader :delivered
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param submitted [Integer] Number of emails submitted via Email API
    # @param delivered [Integer] Number of emails delivered via Email API
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailApiStatResponse]
    def initialize(submitted: OMIT, delivered: OMIT, additional_properties: nil)
      @submitted = submitted if submitted != OMIT
      @delivered = delivered if delivered != OMIT
      @additional_properties = additional_properties
      @_field_set = { "submitted": submitted, "delivered": delivered }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of EmailApiStatResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailApiStatResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      submitted = struct["submitted"]
      delivered = struct["delivered"]
      new(
        submitted: submitted,
        delivered: delivered,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailApiStatResponse to a JSON object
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
      obj.submitted&.is_a?(Integer) != false || raise("Passed value for field obj.submitted is not the expected type, validation failed.")
      obj.delivered&.is_a?(Integer) != false || raise("Passed value for field obj.delivered is not the expected type, validation failed.")
    end
  end
end
