# frozen_string_literal: true

require_relative "interest_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class InterestCreatedResponse
    # @return [String] Object type
    attr_reader :object
    # @return [CakemailApiClient::InterestFullResponse] Created interest details
    attr_reader :data
    # @return [Boolean] Whether the interest was created
    attr_reader :created
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String] Object type
    # @param data [CakemailApiClient::InterestFullResponse] Created interest details
    # @param created [Boolean] Whether the interest was created
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::InterestCreatedResponse]
    def initialize(data:, object: OMIT, created: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @data = data
      @created = created if created != OMIT
      @additional_properties = additional_properties
      @_field_set = { "object": object, "data": data, "created": created }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of InterestCreatedResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::InterestCreatedResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      object = struct["object"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::InterestFullResponse.from_json(json_object: data)
      end
      created = struct["created"]
      new(
        object: object,
        data: data,
        created: created,
        additional_properties: struct
      )
    end

    # Serialize an instance of InterestCreatedResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      CakemailApiClient::InterestFullResponse.validate_raw(obj: obj.data)
      obj.created&.is_a?(Boolean) != false || raise("Passed value for field obj.created is not the expected type, validation failed.")
    end
  end
end
