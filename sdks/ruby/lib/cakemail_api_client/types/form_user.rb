# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class FormUser
    # @return [Integer] User ID
    attr_reader :id
    # @return [String] User email
    attr_reader :email
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] User ID
    # @param email [String] User email
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::FormUser]
    def initialize(id: OMIT, email: OMIT, additional_properties: nil)
      @id = id if id != OMIT
      @email = email if email != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "email": email }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of FormUser
    #
    # @param json_object [String]
    # @return [CakemailApiClient::FormUser]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      email = struct["email"]
      new(
        id: id,
        email: email,
        additional_properties: struct
      )
    end

    # Serialize an instance of FormUser to a JSON object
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
      obj.id&.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.email&.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
    end
  end
end
