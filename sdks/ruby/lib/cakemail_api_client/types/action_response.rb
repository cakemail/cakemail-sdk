# frozen_string_literal: true

require_relative "action_condition"
require_relative "action_type"
require_relative "action_email_settings"
require "ostruct"
require "json"

module CakemailApiClient
  class ActionResponse
    # @return [String]
    attr_reader :id
    # @return [Integer]
    attr_reader :created_on
    # @return [Integer]
    attr_reader :updated_on
    # @return [String]
    attr_reader :name
    # @return [String]
    attr_reader :parent_id
    # @return [CakemailApiClient::ActionCondition]
    attr_reader :condition
    # @return [Integer]
    attr_reader :delay
    # @return [CakemailApiClient::ACTION_TYPE]
    attr_reader :type
    # @return [CakemailApiClient::ActionEmailSettings]
    attr_reader :email_settings
    # @return [String]
    attr_reader :thumbnail_url
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String]
    # @param created_on [Integer]
    # @param updated_on [Integer]
    # @param name [String]
    # @param parent_id [String]
    # @param condition [CakemailApiClient::ActionCondition]
    # @param delay [Integer]
    # @param type [CakemailApiClient::ACTION_TYPE]
    # @param email_settings [CakemailApiClient::ActionEmailSettings]
    # @param thumbnail_url [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ActionResponse]
    def initialize(id:, name:, condition:, delay:, type:, thumbnail_url:, created_on: OMIT, updated_on: OMIT, parent_id: OMIT,
                   email_settings: OMIT, additional_properties: nil)
      @id = id
      @created_on = created_on if created_on != OMIT
      @updated_on = updated_on if updated_on != OMIT
      @name = name
      @parent_id = parent_id if parent_id != OMIT
      @condition = condition
      @delay = delay
      @type = type
      @email_settings = email_settings if email_settings != OMIT
      @thumbnail_url = thumbnail_url
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "created_on": created_on,
        "updated_on": updated_on,
        "name": name,
        "parent_id": parent_id,
        "condition": condition,
        "delay": delay,
        "type": type,
        "email_settings": email_settings,
        "thumbnail_url": thumbnail_url
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ActionResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ActionResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      created_on = struct["created_on"]
      updated_on = struct["updated_on"]
      name = struct["name"]
      parent_id = struct["parent_id"]
      condition = struct["condition"]
      delay = struct["delay"]
      type = struct["type"]
      if parsed_json["email_settings"].nil?
        email_settings = nil
      else
        email_settings = parsed_json["email_settings"].to_json
        email_settings = CakemailApiClient::ActionEmailSettings.from_json(json_object: email_settings)
      end
      thumbnail_url = struct["thumbnail_url"]
      new(
        id: id,
        created_on: created_on,
        updated_on: updated_on,
        name: name,
        parent_id: parent_id,
        condition: condition,
        delay: delay,
        type: type,
        email_settings: email_settings,
        thumbnail_url: thumbnail_url,
        additional_properties: struct
      )
    end

    # Serialize an instance of ActionResponse to a JSON object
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
      obj.created_on&.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.updated_on&.is_a?(Integer) != false || raise("Passed value for field obj.updated_on is not the expected type, validation failed.")
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.parent_id&.is_a?(String) != false || raise("Passed value for field obj.parent_id is not the expected type, validation failed.")
      obj.condition.is_a?(CakemailApiClient::ActionCondition) != false || raise("Passed value for field obj.condition is not the expected type, validation failed.")
      obj.delay.is_a?(Integer) != false || raise("Passed value for field obj.delay is not the expected type, validation failed.")
      obj.type.is_a?(String) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.email_settings.nil? || CakemailApiClient::ActionEmailSettings.validate_raw(obj: obj.email_settings)
      obj.thumbnail_url.is_a?(String) != false || raise("Passed value for field obj.thumbnail_url is not the expected type, validation failed.")
    end
  end
end
