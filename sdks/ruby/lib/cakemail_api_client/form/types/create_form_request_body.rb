# frozen_string_literal: true

require "json"
require_relative "../../types/create_form"
require_relative "../../types/create_enhanced_form"

module CakemailApiClient
  class Form
    # Form data - use 'type': 'basic' for basic forms or 'type': 'enhanced' for
    #  enhanced forms
    class CreateFormRequestBody
      # Deserialize a JSON object to an instance of CreateFormRequestBody
      #
      # @param json_object [String]
      # @return [CakemailApiClient::Form::CreateFormRequestBody]
      def self.from_json(json_object:)
        struct = JSON.parse(json_object, object_class: OpenStruct)
        begin
          CakemailApiClient::CreateForm.validate_raw(obj: struct)
          return CakemailApiClient::CreateForm.from_json(json_object: json_object) unless json_object.nil?

          return nil
        rescue StandardError
          # noop
        end
        begin
          CakemailApiClient::CreateEnhancedForm.validate_raw(obj: struct)
          return CakemailApiClient::CreateEnhancedForm.from_json(json_object: json_object) unless json_object.nil?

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
          return CakemailApiClient::CreateForm.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        begin
          return CakemailApiClient::CreateEnhancedForm.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        raise("Passed value matched no type within the union, validation failed.")
      end
    end
  end
end
