# frozen_string_literal: true

require_relative "action_default_email_settings"
require "ostruct"
require "json"

module CakemailApiClient
  class WorkflowFromBlueprint
    # @return [String]
    attr_reader :id
    # @return [CakemailApiClient::ActionDefaultEmailSettings]
    attr_reader :email_settings
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String]
    # @param email_settings [CakemailApiClient::ActionDefaultEmailSettings]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::WorkflowFromBlueprint]
    def initialize(id:, email_settings: OMIT, additional_properties: nil)
      @id = id
      @email_settings = email_settings if email_settings != OMIT
      @additional_properties = additional_properties
      @_field_set = { "id": id, "email_settings": email_settings }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of WorkflowFromBlueprint
    #
    # @param json_object [String]
    # @return [CakemailApiClient::WorkflowFromBlueprint]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      if parsed_json["email_settings"].nil?
        email_settings = nil
      else
        email_settings = parsed_json["email_settings"].to_json
        email_settings = CakemailApiClient::ActionDefaultEmailSettings.from_json(json_object: email_settings)
      end
      new(
        id: id,
        email_settings: email_settings,
        additional_properties: struct
      )
    end

    # Serialize an instance of WorkflowFromBlueprint to a JSON object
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
      obj.email_settings.nil? || CakemailApiClient::ActionDefaultEmailSettings.validate_raw(obj: obj.email_settings)
    end
  end
end
