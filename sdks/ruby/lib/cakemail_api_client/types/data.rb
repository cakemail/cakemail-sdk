# frozen_string_literal: true

require "json"
require_relative "form_full_response"
require_relative "enhanced_form_response"

module CakemailApiClient
  # Updated form details
  class Data
    # Deserialize a JSON object to an instance of Data
    #
    # @param json_object [String]
    # @return [CakemailApiClient::Data]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      begin
        CakemailApiClient::FormFullResponse.validate_raw(obj: struct)
        return CakemailApiClient::FormFullResponse.from_json(json_object: json_object) unless json_object.nil?

        return nil
      rescue StandardError
        # noop
      end
      begin
        CakemailApiClient::EnhancedFormResponse.validate_raw(obj: struct)
        return CakemailApiClient::EnhancedFormResponse.from_json(json_object: json_object) unless json_object.nil?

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
        return CakemailApiClient::FormFullResponse.validate_raw(obj: obj)
      rescue StandardError
        # noop
      end
      begin
        return CakemailApiClient::EnhancedFormResponse.validate_raw(obj: obj)
      rescue StandardError
        # noop
      end
      raise("Passed value matched no type within the union, validation failed.")
    end
  end
end
