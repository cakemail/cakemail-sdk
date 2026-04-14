# frozen_string_literal: true

require_relative "cursor"
require "ostruct"
require "json"

module CakemailApiClient
  class PaginationWithCursor
    # @return [Integer] Current page number
    attr_reader :page
    # @return [Integer] Number of items per page
    attr_reader :per_page
    # @return [Integer] Total number of items
    attr_reader :count
    # @return [CakemailApiClient::Cursor] Cursor for pagination
    attr_reader :cursor
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param page [Integer] Current page number
    # @param per_page [Integer] Number of items per page
    # @param count [Integer] Total number of items
    # @param cursor [CakemailApiClient::Cursor] Cursor for pagination
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::PaginationWithCursor]
    def initialize(page: OMIT, per_page: OMIT, count: OMIT, cursor: OMIT, additional_properties: nil)
      @page = page if page != OMIT
      @per_page = per_page if per_page != OMIT
      @count = count if count != OMIT
      @cursor = cursor if cursor != OMIT
      @additional_properties = additional_properties
      @_field_set = { "page": page, "per_page": per_page, "count": count, "cursor": cursor }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of PaginationWithCursor
    #
    # @param json_object [String]
    # @return [CakemailApiClient::PaginationWithCursor]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      page = struct["page"]
      per_page = struct["per_page"]
      count = struct["count"]
      if parsed_json["cursor"].nil?
        cursor = nil
      else
        cursor = parsed_json["cursor"].to_json
        cursor = CakemailApiClient::Cursor.from_json(json_object: cursor)
      end
      new(
        page: page,
        per_page: per_page,
        count: count,
        cursor: cursor,
        additional_properties: struct
      )
    end

    # Serialize an instance of PaginationWithCursor to a JSON object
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
      obj.page&.is_a?(Integer) != false || raise("Passed value for field obj.page is not the expected type, validation failed.")
      obj.per_page&.is_a?(Integer) != false || raise("Passed value for field obj.per_page is not the expected type, validation failed.")
      obj.count&.is_a?(Integer) != false || raise("Passed value for field obj.count is not the expected type, validation failed.")
      obj.cursor.nil? || CakemailApiClient::Cursor.validate_raw(obj: obj.cursor)
    end
  end
end
