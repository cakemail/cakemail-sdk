# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class SegmentFullResponse
    # @return [Integer] Segment id
    attr_reader :id
    # @return [String] Segment name
    attr_reader :name
    # @return [String] SQL-like expression
    attr_reader :query
    # @return [String] FIQL expression
    attr_reader :fiql
    # @return [Hash{String => Object}] JSON expression
    attr_reader :json
    # @return [Integer] Number of campaigns using this Segment
    attr_reader :campaigns_count
    # @return [Integer] Last used date (Unix time)
    attr_reader :last_used
    # @return [Integer] Creation date (Unix time)
    attr_reader :created_on
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Segment id
    # @param name [String] Segment name
    # @param query [String] SQL-like expression
    # @param fiql [String] FIQL expression
    # @param json [Hash{String => Object}] JSON expression
    # @param campaigns_count [Integer] Number of campaigns using this Segment
    # @param last_used [Integer] Last used date (Unix time)
    # @param created_on [Integer] Creation date (Unix time)
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SegmentFullResponse]
    def initialize(id:, name:, campaigns_count:, last_used:, created_on:, query: OMIT, fiql: OMIT, json: OMIT,
                   additional_properties: nil)
      @id = id
      @name = name
      @query = query if query != OMIT
      @fiql = fiql if fiql != OMIT
      @json = json if json != OMIT
      @campaigns_count = campaigns_count
      @last_used = last_used
      @created_on = created_on
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "query": query,
        "fiql": fiql,
        "json": json,
        "campaigns_count": campaigns_count,
        "last_used": last_used,
        "created_on": created_on
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SegmentFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SegmentFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      name = struct["name"]
      query = struct["query"]
      fiql = struct["fiql"]
      json = struct["json"]
      campaigns_count = struct["campaigns_count"]
      last_used = struct["last_used"]
      created_on = struct["created_on"]
      new(
        id: id,
        name: name,
        query: query,
        fiql: fiql,
        json: json,
        campaigns_count: campaigns_count,
        last_used: last_used,
        created_on: created_on,
        additional_properties: struct
      )
    end

    # Serialize an instance of SegmentFullResponse to a JSON object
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
      obj.id.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.query&.is_a?(String) != false || raise("Passed value for field obj.query is not the expected type, validation failed.")
      obj.fiql&.is_a?(String) != false || raise("Passed value for field obj.fiql is not the expected type, validation failed.")
      obj.json&.is_a?(Hash) != false || raise("Passed value for field obj.json is not the expected type, validation failed.")
      obj.campaigns_count.is_a?(Integer) != false || raise("Passed value for field obj.campaigns_count is not the expected type, validation failed.")
      obj.last_used.is_a?(Integer) != false || raise("Passed value for field obj.last_used is not the expected type, validation failed.")
      obj.created_on.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
    end
  end
end
