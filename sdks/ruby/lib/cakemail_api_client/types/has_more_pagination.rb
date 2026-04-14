# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class HasMorePagination
    # @return [Integer] Current page number
    attr_reader :page
    # @return [Integer] Number of items per page
    attr_reader :per_page
    # @return [Boolean] Whether more items are available
    attr_reader :has_more
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param page [Integer] Current page number
    # @param per_page [Integer] Number of items per page
    # @param has_more [Boolean] Whether more items are available
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::HasMorePagination]
    def initialize(page: OMIT, per_page: OMIT, has_more: OMIT, additional_properties: nil)
      @page = page if page != OMIT
      @per_page = per_page if per_page != OMIT
      @has_more = has_more if has_more != OMIT
      @additional_properties = additional_properties
      @_field_set = { "page": page, "per_page": per_page, "has_more": has_more }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of HasMorePagination
    #
    # @param json_object [String]
    # @return [CakemailApiClient::HasMorePagination]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      page = struct["page"]
      per_page = struct["per_page"]
      has_more = struct["has_more"]
      new(
        page: page,
        per_page: per_page,
        has_more: has_more,
        additional_properties: struct
      )
    end

    # Serialize an instance of HasMorePagination to a JSON object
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
      obj.has_more&.is_a?(Boolean) != false || raise("Passed value for field obj.has_more is not the expected type, validation failed.")
    end
  end
end
