# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ChallengeResponse
    # @return [String] MFA challenge identifier to submit to /token/challenge with a code
    attr_reader :challenge
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param challenge [String] MFA challenge identifier to submit to /token/challenge with a code
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ChallengeResponse]
    def initialize(challenge:, additional_properties: nil)
      @challenge = challenge
      @additional_properties = additional_properties
      @_field_set = { "challenge": challenge }
    end

    # Deserialize a JSON object to an instance of ChallengeResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ChallengeResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      challenge = struct["challenge"]
      new(challenge: challenge, additional_properties: struct)
    end

    # Serialize an instance of ChallengeResponse to a JSON object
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
      obj.challenge.is_a?(String) != false || raise("Passed value for field obj.challenge is not the expected type, validation failed.")
    end
  end
end
