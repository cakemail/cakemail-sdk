# frozen_string_literal: true

require "json"
require_relative "contact_full_response"
require_relative "contact_simple_response"

module CakemailApiClient
  class ImportContactsResponseDataItem
    # Deserialize a JSON object to an instance of ImportContactsResponseDataItem
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ImportContactsResponseDataItem]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      begin
        CakemailApiClient::ContactFullResponse.validate_raw(obj: struct)
        return CakemailApiClient::ContactFullResponse.from_json(json_object: json_object) unless json_object.nil?

        return nil
      rescue StandardError
        # noop
      end
      begin
        CakemailApiClient::ContactSimpleResponse.validate_raw(obj: struct)
        return CakemailApiClient::ContactSimpleResponse.from_json(json_object: json_object) unless json_object.nil?

        return nil
      rescue StandardError
        # noop
      end
      struct
    end

    # Leveraged for Union-type generation, validate_raw attempts to parse the given
    #  hash and check each fields type against the current object's property
    #  definitions.
    #
    # @param obj [Object]
    # @return [Void]
    def self.validate_raw(obj:)
      begin
        return CakemailApiClient::ContactFullResponse.validate_raw(obj: obj)
      rescue StandardError
        # noop
      end
      begin
        return CakemailApiClient::ContactSimpleResponse.validate_raw(obj: obj)
      rescue StandardError
        # noop
      end
      raise("Passed value matched no type within the union, validation failed.")
    end
  end
end
