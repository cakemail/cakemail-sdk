# frozen_string_literal: true

require_relative "account_full_response"
require "ostruct"
require "json"

module CakemailApiClient
  class ConfirmAccountResponse
    # @return [String]
    attr_reader :id
    # @return [String]
    attr_reader :object
    # @return [String]
    attr_reader :email
    # @return [CakemailApiClient::AccountFullResponse]
    attr_reader :data
    # @return [String]
    attr_reader :metadata
    # @return [Boolean]
    attr_reader :confirmed
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String]
    # @param object [String]
    # @param email [String]
    # @param data [CakemailApiClient::AccountFullResponse]
    # @param metadata [String]
    # @param confirmed [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ConfirmAccountResponse]
    def initialize(id:, object: OMIT, email: OMIT, data: OMIT, metadata: OMIT, confirmed: OMIT,
                   additional_properties: nil)
      @id = id
      @object = object if object != OMIT
      @email = email if email != OMIT
      @data = data if data != OMIT
      @metadata = metadata if metadata != OMIT
      @confirmed = confirmed if confirmed != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "object": object,
        "email": email,
        "data": data,
        "metadata": metadata,
        "confirmed": confirmed
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ConfirmAccountResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ConfirmAccountResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      object = struct["object"]
      email = struct["email"]
      if parsed_json["data"].nil?
        data = nil
      else
        data = parsed_json["data"].to_json
        data = CakemailApiClient::AccountFullResponse.from_json(json_object: data)
      end
      metadata = struct["metadata"]
      confirmed = struct["confirmed"]
      new(
        id: id,
        object: object,
        email: email,
        data: data,
        metadata: metadata,
        confirmed: confirmed,
        additional_properties: struct
      )
    end

    # Serialize an instance of ConfirmAccountResponse to a JSON object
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
      obj.email&.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.data.nil? || CakemailApiClient::AccountFullResponse.validate_raw(obj: obj.data)
      obj.metadata&.is_a?(String) != false || raise("Passed value for field obj.metadata is not the expected type, validation failed.")
      obj.confirmed&.is_a?(Boolean) != false || raise("Passed value for field obj.confirmed is not the expected type, validation failed.")
    end
  end
end
