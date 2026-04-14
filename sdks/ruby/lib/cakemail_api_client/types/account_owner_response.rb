# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class AccountOwnerResponse
    # @return [String] ID of the user who owns this account, null if no owner is set
    attr_reader :user_id
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param user_id [String] ID of the user who owns this account, null if no owner is set
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AccountOwnerResponse]
    def initialize(user_id: OMIT, additional_properties: nil)
      @user_id = user_id if user_id != OMIT
      @additional_properties = additional_properties
      @_field_set = { "user_id": user_id }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of AccountOwnerResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AccountOwnerResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      user_id = struct["user_id"]
      new(user_id: user_id, additional_properties: struct)
    end

    # Serialize an instance of AccountOwnerResponse to a JSON object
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
      obj.user_id&.is_a?(String) != false || raise("Passed value for field obj.user_id is not the expected type, validation failed.")
    end
  end
end
