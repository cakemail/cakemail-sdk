# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class UserSummaryResponse
    # @return [String] Unique user identifier
    attr_reader :id
    # @return [String] User email address
    attr_reader :email
    # @return [String] User status: active, suspended, or pending
    attr_reader :status
    # @return [String] First name
    attr_reader :first_name
    # @return [String] Last name
    attr_reader :last_name
    # @return [Integer] Last login or activity timestamp (Unix epoch)
    attr_reader :last_activity_on
    # @return [Integer] Account creation timestamp (Unix epoch)
    attr_reader :created_on
    # @return [Integer] Expiration timestamp for pending users (Unix epoch)
    attr_reader :expires_on
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique user identifier
    # @param email [String] User email address
    # @param status [String] User status: active, suspended, or pending
    # @param first_name [String] First name
    # @param last_name [String] Last name
    # @param last_activity_on [Integer] Last login or activity timestamp (Unix epoch)
    # @param created_on [Integer] Account creation timestamp (Unix epoch)
    # @param expires_on [Integer] Expiration timestamp for pending users (Unix epoch)
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UserSummaryResponse]
    def initialize(id:, email:, status: OMIT, first_name: OMIT, last_name: OMIT, last_activity_on: OMIT,
                   created_on: OMIT, expires_on: OMIT, additional_properties: nil)
      @id = id
      @email = email
      @status = status if status != OMIT
      @first_name = first_name if first_name != OMIT
      @last_name = last_name if last_name != OMIT
      @last_activity_on = last_activity_on if last_activity_on != OMIT
      @created_on = created_on if created_on != OMIT
      @expires_on = expires_on if expires_on != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "email": email,
        "status": status,
        "first_name": first_name,
        "last_name": last_name,
        "last_activity_on": last_activity_on,
        "created_on": created_on,
        "expires_on": expires_on
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UserSummaryResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UserSummaryResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      email = struct["email"]
      status = struct["status"]
      first_name = struct["first_name"]
      last_name = struct["last_name"]
      last_activity_on = struct["last_activity_on"]
      created_on = struct["created_on"]
      expires_on = struct["expires_on"]
      new(
        id: id,
        email: email,
        status: status,
        first_name: first_name,
        last_name: last_name,
        last_activity_on: last_activity_on,
        created_on: created_on,
        expires_on: expires_on,
        additional_properties: struct
      )
    end

    # Serialize an instance of UserSummaryResponse to a JSON object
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
      obj.id.is_a?(String) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.status&.is_a?(String) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.first_name&.is_a?(String) != false || raise("Passed value for field obj.first_name is not the expected type, validation failed.")
      obj.last_name&.is_a?(String) != false || raise("Passed value for field obj.last_name is not the expected type, validation failed.")
      obj.last_activity_on&.is_a?(Integer) != false || raise("Passed value for field obj.last_activity_on is not the expected type, validation failed.")
      obj.created_on&.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.expires_on&.is_a?(Integer) != false || raise("Passed value for field obj.expires_on is not the expected type, validation failed.")
    end
  end
end
