# frozen_string_literal: true

require "json"
require_relative "../../types/patch_form"
require_relative "../../types/patch_enhanced_form"

module CakemailApiClient
  class Form
    # Form data - use 'type': 'basic' for basic forms or 'type': 'enhanced' for
    #  enhanced forms
    class PatchFormRequestBody
      # Deserialize a JSON object to an instance of PatchFormRequestBody
      #
      # @param json_object [String]
      # @return [CakemailApiClient::Form::PatchFormRequestBody]
      def self.from_json(json_object:)
        struct = JSON.parse(json_object, object_class: OpenStruct)
        begin
          CakemailApiClient::PatchForm.validate_raw(obj: struct)
          return CakemailApiClient::PatchForm.from_json(json_object: json_object) unless json_object.nil?

          return nil
        rescue StandardError
          # noop
        end
        begin
          CakemailApiClient::PatchEnhancedForm.validate_raw(obj: struct)
          return CakemailApiClient::PatchEnhancedForm.from_json(json_object: json_object) unless json_object.nil?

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
          return CakemailApiClient::PatchForm.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        begin
          return CakemailApiClient::PatchEnhancedForm.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        raise("Passed value matched no type within the union, validation failed.")
      end
    end
  end
end
