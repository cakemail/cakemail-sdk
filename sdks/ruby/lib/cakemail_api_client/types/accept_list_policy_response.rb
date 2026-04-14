# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class AcceptListPolicyResponse
    # @return [Integer]
    attr_reader :id
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :policy_accepted
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer]
    # @param object [String]
    # @param policy_accepted [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AcceptListPolicyResponse]
    def initialize(id:, object: OMIT, policy_accepted: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @policy_accepted = policy_accepted if policy_accepted != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "policy_accepted": policy_accepted }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of AcceptListPolicyResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AcceptListPolicyResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      object = struct["object"]
      policy_accepted = struct["policy_accepted"]
      new(
        id: id,
        object: object,
        policy_accepted: policy_accepted,
        additional_properties: struct
      )
    end

    # Serialize an instance of AcceptListPolicyResponse to a JSON object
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
      obj.id.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.policy_accepted&.is_a?(Boolean) != false || raise("Passed value for field obj.policy_accepted is not the expected type, validation failed.")
    end
  end
end
