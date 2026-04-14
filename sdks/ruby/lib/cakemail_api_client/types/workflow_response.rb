# frozen_string_literal: true

require_relative "workflow_status"
require_relative "workflow_trigger"
require_relative "workflow_audience"
require "ostruct"
require "json"

module CakemailApiClient
  class WorkflowResponse
    # @return [String]
    attr_reader :id
    # @return [String]
    attr_reader :name
    # @return [String]
    attr_reader :description
    # @return [String]
    attr_reader :goal
    # @return [CakemailApiClient::WorkflowStatus]
    attr_reader :status
    # @return [CakemailApiClient::WorkflowTrigger]
    attr_reader :trigger
    # @return [CakemailApiClient::WorkflowAudience]
    attr_reader :audience
    # @return [Integer]
    attr_reader :created_on
    # @return [Integer]
    attr_reader :updated_on
    # @return [Integer]
    attr_reader :activated_on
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
    # @param status [CakemailApiClient::WorkflowStatus]
    # @param trigger [CakemailApiClient::WorkflowTrigger]
    # @param audience [CakemailApiClient::WorkflowAudience]
    # @param created_on [Integer]
    # @param updated_on [Integer]
    # @param activated_on [Integer]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::WorkflowResponse]
    def initialize(id:, name: OMIT, description: OMIT, goal: OMIT, status: OMIT, trigger: OMIT, audience: OMIT,
                   created_on: OMIT, updated_on: OMIT, activated_on: OMIT, additional_properties: nil)
      @id = id
      @name = name if name != OMIT
      @description = description if description != OMIT
      @goal = goal if goal != OMIT
      @status = status if status != OMIT
      @trigger = trigger if trigger != OMIT
      @audience = audience if audience != OMIT
      @created_on = created_on if created_on != OMIT
      @updated_on = updated_on if updated_on != OMIT
      @activated_on = activated_on if activated_on != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "description": description,
        "goal": goal,
        "status": status,
        "trigger": trigger,
        "audience": audience,
        "created_on": created_on,
        "updated_on": updated_on,
        "activated_on": activated_on
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of WorkflowResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::WorkflowResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      name = struct["name"]
      description = struct["description"]
      goal = struct["goal"]
      status = struct["status"]
      trigger = struct["trigger"]
      if parsed_json["audience"].nil?
        audience = nil
      else
        audience = parsed_json["audience"].to_json
        audience = CakemailApiClient::WorkflowAudience.from_json(json_object: audience)
      end
      created_on = struct["created_on"]
      updated_on = struct["updated_on"]
      activated_on = struct["activated_on"]
      new(
        id: id,
        name: name,
        description: description,
        goal: goal,
        status: status,
        trigger: trigger,
        audience: audience,
        created_on: created_on,
        updated_on: updated_on,
        activated_on: activated_on,
        additional_properties: struct
      )
    end

    # Serialize an instance of WorkflowResponse to a JSON object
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
      obj.name&.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
      obj.goal&.is_a?(String) != false || raise("Passed value for field obj.goal is not the expected type, validation failed.")
      obj.status&.is_a?(CakemailApiClient::WorkflowStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.trigger&.is_a?(CakemailApiClient::WorkflowTrigger) != false || raise("Passed value for field obj.trigger is not the expected type, validation failed.")
      obj.audience.nil? || CakemailApiClient::WorkflowAudience.validate_raw(obj: obj.audience)
      obj.created_on&.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.updated_on&.is_a?(Integer) != false || raise("Passed value for field obj.updated_on is not the expected type, validation failed.")
      obj.activated_on&.is_a?(Integer) != false || raise("Passed value for field obj.activated_on is not the expected type, validation failed.")
    end
  end
end
