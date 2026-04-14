# frozen_string_literal: true

require_relative "task_status"
require_relative "requested_by_user"
require_relative "task_type"
require "ostruct"
require "json"

module CakemailApiClient
  class SuppressedEmailsExportResponse
    # @return [String] Task id
    attr_reader :id
    # @return [CakemailApiClient::TaskStatus] Task status
    attr_reader :status
    # @return [Integer] Creation date (Unix time)
    attr_reader :created_on
    # @return [Integer] Expiration date (Unix time)
    attr_reader :expires_on
    # @return [Integer] Task progress percentage
    attr_reader :progress
    # @return [CakemailApiClient::RequestedByUser] User who requested the task
    attr_reader :requested_by
    # @return [CakemailApiClient::TaskType] Task type
    attr_reader :type
    # @return [String] Task description
    attr_reader :description
    # @return [Hash{String => Object}] Task parameters
    attr_reader :payload
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Task id
    # @param status [CakemailApiClient::TaskStatus] Task status
    # @param created_on [Integer] Creation date (Unix time)
    # @param expires_on [Integer] Expiration date (Unix time)
    # @param progress [Integer] Task progress percentage
    # @param requested_by [CakemailApiClient::RequestedByUser] User who requested the task
    # @param type [CakemailApiClient::TaskType] Task type
    # @param description [String] Task description
    # @param payload [Hash{String => Object}] Task parameters
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SuppressedEmailsExportResponse]
    def initialize(id:, status:, created_on:, expires_on:, requested_by:, payload:, progress: OMIT, type: OMIT,
                   description: OMIT, additional_properties: nil)
      @id = id
      @status = status
      @created_on = created_on
      @expires_on = expires_on
      @progress = progress if progress != OMIT
      @requested_by = requested_by
      @type = type if type != OMIT
      @description = description if description != OMIT
      @payload = payload
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "status": status,
        "created_on": created_on,
        "expires_on": expires_on,
        "progress": progress,
        "requested_by": requested_by,
        "type": type,
        "description": description,
        "payload": payload
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SuppressedEmailsExportResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SuppressedEmailsExportResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      status = struct["status"]
      created_on = struct["created_on"]
      expires_on = struct["expires_on"]
      progress = struct["progress"]
      if parsed_json["requested_by"].nil?
        requested_by = nil
      else
        requested_by = parsed_json["requested_by"].to_json
        requested_by = CakemailApiClient::RequestedByUser.from_json(json_object: requested_by)
      end
      type = struct["type"]
      description = struct["description"]
      payload = struct["payload"]
      new(
        id: id,
        status: status,
        created_on: created_on,
        expires_on: expires_on,
        progress: progress,
        requested_by: requested_by,
        type: type,
        description: description,
        payload: payload,
        additional_properties: struct
      )
    end

    # Serialize an instance of SuppressedEmailsExportResponse to a JSON object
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
      obj.status.is_a?(CakemailApiClient::TaskStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.created_on.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.expires_on.is_a?(Integer) != false || raise("Passed value for field obj.expires_on is not the expected type, validation failed.")
      obj.progress&.is_a?(Integer) != false || raise("Passed value for field obj.progress is not the expected type, validation failed.")
      CakemailApiClient::RequestedByUser.validate_raw(obj: obj.requested_by)
      obj.type&.is_a?(CakemailApiClient::TaskType) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
      obj.payload.is_a?(Hash) != false || raise("Passed value for field obj.payload is not the expected type, validation failed.")
    end
  end
end
