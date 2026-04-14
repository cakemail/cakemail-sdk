# frozen_string_literal: true

require_relative "transactional_email_template_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class CreateTransactionalEmailTemplateResponse
    # @return [Integer]
    attr_reader :id
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :created
    # @return [CakemailApiClient::TransactionalEmailTemplateFullResponse]
    attr_reader :data
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer]
    # @param object [String]
    # @param created [Boolean]
    # @param data [CakemailApiClient::TransactionalEmailTemplateFullResponse]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CreateTransactionalEmailTemplateResponse]
    def initialize(id:, data:, object: OMIT, created: OMIT, additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @created = created if created != OMIT
      @data = data
      @additional_properties = additional_properties
      @_field_set = { "id": id, "object": object, "created": created, "data": data }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of
    #  CreateTransactionalEmailTemplateResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CreateTransactionalEmailTemplateResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      object = struct["object"]
      created = struct["created"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::TransactionalEmailTemplateFullResponse.from_json(json_object: data)
      end
      new(
        id: id,
        object: object,
        created: created,
        data: data,
        additional_properties: struct
      )
    end

    # Serialize an instance of CreateTransactionalEmailTemplateResponse to a JSON
    #  object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.created&.is_a?(Boolean) != false || raise("Passed value for field obj.created is not the expected type, validation failed.")
      CakemailApiClient::TransactionalEmailTemplateFullResponse.validate_raw(obj: obj.data)
    end
  end
end
