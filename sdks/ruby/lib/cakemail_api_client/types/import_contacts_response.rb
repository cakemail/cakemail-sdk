# frozen_string_literal: true

require_relative "import_contacts_response_data_item"
require_relative "import_contacts_response_errors_item"
require "ostruct"
require "json"

module CakemailApiClient
  class ImportContactsResponse
    # @return [String] Unique identifier for this import batch
    attr_reader :import_id
    # @return [Array<Integer>] IDs of successfully imported contacts
    attr_reader :id
    # @return [String] Object type
    attr_reader :object
    # @return [Boolean] Whether the import succeeded
    attr_reader :imported
    # @return [Array<CakemailApiClient::ImportContactsResponseDataItem>] Imported contact details
    attr_reader :data
    # @return [Array<CakemailApiClient::ImportContactsResponseErrorsItem>] Errors encountered during import
    attr_reader :errors
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param import_id [String] Unique identifier for this import batch
    # @param id [Array<Integer>] IDs of successfully imported contacts
    # @param object [String] Object type
    # @param imported [Boolean] Whether the import succeeded
    # @param data [Array<CakemailApiClient::ImportContactsResponseDataItem>] Imported contact details
    # @param errors [Array<CakemailApiClient::ImportContactsResponseErrorsItem>] Errors encountered during import
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ImportContactsResponse]
    def initialize(id:, import_id: OMIT, object: OMIT, imported: OMIT, data: OMIT, errors: OMIT,
                   additional_properties: nil)
      @import_id = import_id if import_id != OMIT
      @id = id
      @object = object if object != OMIT
      @imported = imported if imported != OMIT
      @data = data if data != OMIT
      @errors = errors if errors != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "import_id": import_id,
        "id": id,
        "object": object,
        "imported": imported,
        "data": data,
        "errors": errors
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ImportContactsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ImportContactsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      import_id = struct["import_id"]
      id = struct["id"]
      object = struct["object"]
      imported = struct["imported"]
      data = parsed_json["data"]&.map do |v|
        v = v.to_json
        CakemailApiClient::ImportContactsResponseDataItem.from_json(json_object: v)
      end
      errors = parsed_json["errors"]&.map do |v|
        v = v.to_json
        CakemailApiClient::ImportContactsResponseErrorsItem.from_json(json_object: v)
      end
      new(
        import_id: import_id,
        id: id,
        object: object,
        imported: imported,
        data: data,
        errors: errors,
        additional_properties: struct
      )
    end

    # Serialize an instance of ImportContactsResponse to a JSON object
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
      obj.import_id&.is_a?(String) != false || raise("Passed value for field obj.import_id is not the expected type, validation failed.")
      obj.id.is_a?(Array) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.imported&.is_a?(Boolean) != false || raise("Passed value for field obj.imported is not the expected type, validation failed.")
      obj.data&.is_a?(Array) != false || raise("Passed value for field obj.data is not the expected type, validation failed.")
      obj.errors&.is_a?(Array) != false || raise("Passed value for field obj.errors is not the expected type, validation failed.")
    end
  end
end
