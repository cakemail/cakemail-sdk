# frozen_string_literal: true

require_relative "workflow_trigger"
require "ostruct"
require "json"

module CakemailApiClient
  class WorkflowBlueprint
    # @return [String]
    attr_reader :id
    # @return [String]
    attr_reader :name
    # @return [String]
    attr_reader :description
    # @return [String]
    attr_reader :goal
    # @return [CakemailApiClient::WorkflowTrigger]
    attr_reader :trigger
    # @return [Integer]
    attr_reader :created_on
    # @return [Integer]
    attr_reader :updated_on
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String]
    # @param name [String]
    # @param description [String]
    # @param goal [String]
    # @param trigger [CakemailApiClient::WorkflowTrigger]
    # @param created_on [Integer]
    # @param updated_on [Integer]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::WorkflowBlueprint]
    def initialize(id:, name:, goal:, description: OMIT, trigger: OMIT, created_on: OMIT, updated_on: OMIT,
                   additional_properties: nil)
      @id = id
      @name = name
      @description = description if description != OMIT
      @goal = goal
      @trigger = trigger if trigger != OMIT
      @created_on = created_on if created_on != OMIT
      @updated_on = updated_on if updated_on != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "description": description,
        "goal": goal,
        "trigger": trigger,
        "created_on": created_on,
        "updated_on": updated_on
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of WorkflowBlueprint
    #
    # @param json_object [String]
    # @return [CakemailApiClient::WorkflowBlueprint]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      name = struct["name"]
      description = struct["description"]
      goal = struct["goal"]
      trigger = struct["trigger"]
      created_on = struct["created_on"]
      updated_on = struct["updated_on"]
      new(
        id: id,
        name: name,
        description: description,
        goal: goal,
        trigger: trigger,
        created_on: created_on,
        updated_on: updated_on,
        additional_properties: struct
      )
    end

    # Serialize an instance of WorkflowBlueprint to a JSON object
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
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
      obj.goal.is_a?(String) != false || raise("Passed value for field obj.goal is not the expected type, validation failed.")
      obj.trigger&.is_a?(CakemailApiClient::WorkflowTrigger) != false || raise("Passed value for field obj.trigger is not the expected type, validation failed.")
      obj.created_on&.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.updated_on&.is_a?(Integer) != false || raise("Passed value for field obj.updated_on is not the expected type, validation failed.")
    end
  end
end
