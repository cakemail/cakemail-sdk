# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class RequestedByUser
    # @return [String] Email of the user who requested the task
    attr_reader :email
    # @return [Integer] User id
    attr_reader :id
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email [String] Email of the user who requested the task
    # @param id [Integer] User id
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::RequestedByUser]
    def initialize(email:, id:, additional_properties: nil)
      @email = email
      @id = id
      @additional_properties = additional_properties
      @_field_set = { "email": email, "id": id }
    end

    # Deserialize a JSON object to an instance of RequestedByUser
    #
    # @param json_object [String]
    # @return [CakemailApiClient::RequestedByUser]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      email = struct["email"]
      id = struct["id"]
      new(
        email: email,
        id: id,
        additional_properties: struct
      )
    end

    # Serialize an instance of RequestedByUser to a JSON object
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
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.id.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
    end
  end
end
