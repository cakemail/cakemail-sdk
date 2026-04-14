# frozen_string_literal: true

require_relative "password_strength_requirement"
require "ostruct"
require "json"

module CakemailApiClient
  class ChangePassword
    # @return [String] Current password (required unless caller has admin override)
    attr_reader :current
    # @return [String] New password (minimum 8 characters)
    attr_reader :new
    # @return [CakemailApiClient::PasswordStrengthRequirement]
    attr_reader :password_strength_requirement
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param current [String] Current password (required unless caller has admin override)
    # @param new [String] New password (minimum 8 characters)
    # @param password_strength_requirement [CakemailApiClient::PasswordStrengthRequirement]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ChangePassword]
    def initialize(new:, current: OMIT, password_strength_requirement: OMIT, additional_properties: nil)
      @current = current if current != OMIT
      @new = new
      @password_strength_requirement = password_strength_requirement if password_strength_requirement != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "current": current,
        "new": new,
        "password_strength_requirement": password_strength_requirement
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ChangePassword
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ChangePassword]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      current = struct["current"]
      new = struct["new"]
      password_strength_requirement = struct["password_strength_requirement"]
      new(
        current: current,
        new: new,
        password_strength_requirement: password_strength_requirement,
        additional_properties: struct
      )
    end

    # Serialize an instance of ChangePassword to a JSON object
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
      obj.current&.is_a?(String) != false || raise("Passed value for field obj.current is not the expected type, validation failed.")
      obj.new.is_a?(String) != false || raise("Passed value for field obj.new is not the expected type, validation failed.")
      obj.password_strength_requirement&.is_a?(CakemailApiClient::PasswordStrengthRequirement) != false || raise("Passed value for field obj.password_strength_requirement is not the expected type, validation failed.")
    end
  end
end
