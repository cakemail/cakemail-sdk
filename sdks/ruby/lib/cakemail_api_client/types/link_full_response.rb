# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class LinkFullResponse
    # @return [Integer] Unique identifier for the link
    attr_reader :id
    # @return [String] Current status of the link
    attr_reader :status
    # @return [String] URL the link points to
    attr_reader :link_to
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Unique identifier for the link
    # @param status [String] Current status of the link
    # @param link_to [String] URL the link points to
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::LinkFullResponse]
    def initialize(id:, status:, link_to:, additional_properties: nil)
      @id = id
      @status = status
      @link_to = link_to
      @additional_properties = additional_properties
      @_field_set = { "id": id, "status": status, "link_to": link_to }
    end

    # Deserialize a JSON object to an instance of LinkFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::LinkFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      status = struct["status"]
      link_to = struct["link_to"]
      new(
        id: id,
        status: status,
        link_to: link_to,
        additional_properties: struct
      )
    end

    # Serialize an instance of LinkFullResponse to a JSON object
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
      obj.status.is_a?(String) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.link_to.is_a?(String) != false || raise("Passed value for field obj.link_to is not the expected type, validation failed.")
    end
  end
end
