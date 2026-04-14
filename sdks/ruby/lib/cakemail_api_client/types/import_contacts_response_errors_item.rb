# frozen_string_literal: true

require "json"
require_relative "import_contact_not_found_error_response"
require_relative "import_contact_invalid_custom_attribute_error_response"
require_relative "import_contact_unknown_error_response"

module CakemailApiClient
  class ImportContactsResponseErrorsItem
    # Deserialize a JSON object to an instance of ImportContactsResponseErrorsItem
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ImportContactsResponseErrorsItem]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      begin
        CakemailApiClient::ImportContactNotFoundErrorResponse.validate_raw(obj: struct)
        unless json_object.nil?
          return CakemailApiClient::ImportContactNotFoundErrorResponse.from_json(json_object: json_object)
        end

        return nil
      rescue StandardError
        # noop
      end
      begin
        CakemailApiClient::ImportContactInvalidCustomAttributeErrorResponse.validate_raw(obj: struct)
        unless json_object.nil?
          return CakemailApiClient::ImportContactInvalidCustomAttributeErrorResponse.from_json(json_object: json_object)
        end

        return nil
      rescue StandardError
        # noop
      end
      begin
        CakemailApiClient::ImportContactUnknownErrorResponse.validate_raw(obj: struct)
        unless json_object.nil?
          return CakemailApiClient::ImportContactUnknownErrorResponse.from_json(json_object: json_object)
        end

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
        return CakemailApiClient::ImportContactNotFoundErrorResponse.validate_raw(obj: obj)
      rescue StandardError
        # noop
      end
      begin
        return CakemailApiClient::ImportContactInvalidCustomAttributeErrorResponse.validate_raw(obj: obj)
      rescue StandardError
        # noop
      end
      begin
        return CakemailApiClient::ImportContactUnknownErrorResponse.validate_raw(obj: obj)
      rescue StandardError
        # noop
      end
      raise("Passed value matched no type within the union, validation failed.")
    end
  end
end
