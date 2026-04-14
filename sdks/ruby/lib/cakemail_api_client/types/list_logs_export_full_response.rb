# frozen_string_literal: true

require_relative "list_logs_export_status"
require_relative "list_logs_export_requested_by"
require "ostruct"
require "json"

module CakemailApiClient
  class ListLogsExportFullResponse
    # @return [String] Export task id
    attr_reader :id
    # @return [Integer] List id
    attr_reader :list_id
    # @return [CakemailApiClient::ListLogsExportStatus] Export status
    attr_reader :status
    # @return [String] Export description
    attr_reader :description
    # @return [CakemailApiClient::ListLogsExportRequestedBy] User who requested the export
    attr_reader :requested_by
    # @return [Integer] Creation date (Unix time)
    attr_reader :created_on
    # @return [Integer] Expiration date (Unix time)
    attr_reader :expires_on
    # @return [Float] Export progress percentage
    attr_reader :progress
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Export task id
    # @param list_id [Integer] List id
    # @param status [CakemailApiClient::ListLogsExportStatus] Export status
    # @param description [String] Export description
    # @param requested_by [CakemailApiClient::ListLogsExportRequestedBy] User who requested the export
    # @param created_on [Integer] Creation date (Unix time)
    # @param expires_on [Integer] Expiration date (Unix time)
    # @param progress [Float] Export progress percentage
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ListLogsExportFullResponse]
    def initialize(id:, list_id:, status:, requested_by:, created_on:, expires_on:, progress:, description: OMIT,
                   additional_properties: nil)
      @id = id
      @list_id = list_id
      @status = status
      @description = description if description != OMIT
      @requested_by = requested_by
      @created_on = created_on
      @expires_on = expires_on
      @progress = progress
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "list_id": list_id,
        "status": status,
        "description": description,
        "requested_by": requested_by,
        "created_on": created_on,
        "expires_on": expires_on,
        "progress": progress
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ListLogsExportFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ListLogsExportFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      list_id = struct["list_id"]
      status = struct["status"]
      description = struct["description"]
      if parsed_json["requested_by"].nil?
        requested_by = nil
      else
        requested_by = parsed_json["requested_by"].to_json
        requested_by = CakemailApiClient::ListLogsExportRequestedBy.from_json(json_object: requested_by)
      end
      created_on = struct["created_on"]
      expires_on = struct["expires_on"]
      progress = struct["progress"]
      new(
        id: id,
        list_id: list_id,
        status: status,
        description: description,
        requested_by: requested_by,
        created_on: created_on,
        expires_on: expires_on,
        progress: progress,
        additional_properties: struct
      )
    end

    # Serialize an instance of ListLogsExportFullResponse to a JSON object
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
      obj.list_id.is_a?(Integer) != false || raise("Passed value for field obj.list_id is not the expected type, validation failed.")
      obj.status.is_a?(CakemailApiClient::ListLogsExportStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
      CakemailApiClient::ListLogsExportRequestedBy.validate_raw(obj: obj.requested_by)
      obj.created_on.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.expires_on.is_a?(Integer) != false || raise("Passed value for field obj.expires_on is not the expected type, validation failed.")
      obj.progress.is_a?(Float) != false || raise("Passed value for field obj.progress is not the expected type, validation failed.")
    end
  end
end
