# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class EmailSenderResponse
    # @return [String] Sender identifier
    attr_reader :id
    # @return [String] Sender display name
    attr_reader :name
    # @return [String] Sender email address
    attr_reader :email
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Sender identifier
    # @param name [String] Sender display name
    # @param email [String] Sender email address
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EmailSenderResponse]
    def initialize(id: OMIT, name: OMIT, email: OMIT, additional_properties: nil)
      @id = id if id != OMIT
      @name = name if name != OMIT
      @email = email if email != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "name": name, "email": email }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of EmailSenderResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EmailSenderResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      name = struct["name"]
      email = struct["email"]
      new(
        id: id,
        name: name,
        email: email,
        additional_properties: struct
      )
    end

    # Serialize an instance of EmailSenderResponse to a JSON object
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
      obj.id&.is_a?(String) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.name&.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.email&.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
    end
  end
end
