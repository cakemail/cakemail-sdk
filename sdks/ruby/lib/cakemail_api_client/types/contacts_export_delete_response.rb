# frozen_string_literal: true

require_relative "contacts_export_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class ContactsExportDeleteResponse
    # @return [String] ID of the deleted export
    attr_reader :id
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the export was deleted
    attr_reader :deleted
    # @return [CakemailApiClient::ContactsExportFullResponse] Deleted export details
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] ID of the deleted export
    # @param object [String] Object type
    # @param deleted [Boolean] Whether the export was deleted
    # @param data [CakemailApiClient::ContactsExportFullResponse] Deleted export details
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ContactsExportDeleteResponse]
    def initialize(id:, data:, object: OMIT, deleted: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @deleted = deleted if deleted != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "deleted": deleted, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ContactsExportDeleteResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ContactsExportDeleteResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      object = struct["object"]
      deleted = struct["deleted"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::ContactsExportFullResponse.from_json(json_object: data)
      end
      new(
        id: id,
        object: object,
        deleted: deleted,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of ContactsExportDeleteResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.deleted&.is_a?(Boolean) != false || raise("Passed value for field obj.deleted is not the expected type, validation failed.")
      CakemailApiClient::ContactsExportFullResponse.validate_raw(obj: obj.data)
    end
  end
end
