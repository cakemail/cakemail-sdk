# frozen_string_literal: true

require_relative "contacts_export_status"
require "ostruct"
require "json"

module CakemailApiClient
  class ContactsExportFullResponse
    # @return [String] Unique identifier for the export task
    attr_reader :id
    # @return [CakemailApiClient::ContactsExportStatus] Current status of the export
    attr_reader :status
    # @return [String] Description of the export
    attr_reader :description
    # @return [Integer] ID of the segment being exported
    attr_reader :segment_id
    # @return [String] Filter query string
    attr_reader :filter
    # @return [String] SQL query used for the export
    attr_reader :query
    # @return [String] FIQL filter expression
    attr_reader :fiql
    # @return [Hash{String => Object}] JSON filter object
    attr_reader :json
    # @return [Integer] Unix timestamp when the export was created
    attr_reader :created_on
    # @return [Integer] Unix timestamp when the export expires
    attr_reader :expires_on
    # @return [Float] Export progress percentage
    attr_reader :progress
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier for the export task
    # @param status [CakemailApiClient::ContactsExportStatus] Current status of the export
    # @param description [String] Description of the export
    # @param segment_id [Integer] ID of the segment being exported
    # @param filter [String] Filter query string
    # @param query [String] SQL query used for the export
    # @param fiql [String] FIQL filter expression
    # @param json [Hash{String => Object}] JSON filter object
    # @param created_on [Integer] Unix timestamp when the export was created
    # @param expires_on [Integer] Unix timestamp when the export expires
    # @param progress [Float] Export progress percentage
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ContactsExportFullResponse]
    def initialize(id:, status:, created_on:, expires_on:, progress:, description: OMIT, segment_id: OMIT, filter: OMIT, query: OMIT, fiql: OMIT,
                   json: OMIT, additional_properties: nil)
      @id = id
      @status = status
      @description = description if description != OMIT
      @segment_id = segment_id if segment_id != OMIT
      @filter = filter if filter != OMIT
      @query = query if query != OMIT
      @fiql = fiql if fiql != OMIT
      @json = json if json != OMIT
      @created_on = created_on
      @expires_on = expires_on
      @progress = progress
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "status": status,
        "description": description,
        "segment_id": segment_id,
        "filter": filter,
        "query": query,
        "fiql": fiql,
        "json": json,
        "created_on": created_on,
        "expires_on": expires_on,
        "progress": progress
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ContactsExportFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ContactsExportFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      status = struct["status"]
      description = struct["description"]
      segment_id = struct["segment_id"]
      filter = struct["filter"]
      query = struct["query"]
      fiql = struct["fiql"]
      json = struct["json"]
      created_on = struct["created_on"]
      expires_on = struct["expires_on"]
      progress = struct["progress"]
      new(
        id: id,
        status: status,
        description: description,
        segment_id: segment_id,
        filter: filter,
        query: query,
        fiql: fiql,
        json: json,
        created_on: created_on,
        expires_on: expires_on,
        progress: progress,
        additional_properties: struct
      )
    end

    # Serialize an instance of ContactsExportFullResponse to a JSON object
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
      obj.status.is_a?(CakemailApiClient::ContactsExportStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
      obj.segment_id&.is_a?(Integer) != false || raise("Passed value for field obj.segment_id is not the expected type, validation failed.")
      obj.filter&.is_a?(String) != false || raise("Passed value for field obj.filter is not the expected type, validation failed.")
      obj.query&.is_a?(String) != false || raise("Passed value for field obj.query is not the expected type, validation failed.")
      obj.fiql&.is_a?(String) != false || raise("Passed value for field obj.fiql is not the expected type, validation failed.")
      obj.json&.is_a?(Hash) != false || raise("Passed value for field obj.json is not the expected type, validation failed.")
      obj.created_on.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.expires_on.is_a?(Integer) != false || raise("Passed value for field obj.expires_on is not the expected type, validation failed.")
      obj.progress.is_a?(Float) != false || raise("Passed value for field obj.progress is not the expected type, validation failed.")
    end
  end
end
