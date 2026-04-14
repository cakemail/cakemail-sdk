# frozen_string_literal: true

require "json"
require_relative "../../types/update_transactional_email_template_template_content"
require_relative "../../types/update_transactional_email_from_template"

module CakemailApiClient
  class TransactionalEmail
    class Content
      # Deserialize a JSON object to an instance of Content
      #
      # @param json_object [String]
      # @return [CakemailApiClient::TransactionalEmail::Content]
      def self.from_json(json_object:)
        struct = JSON.parse(json_object, object_class: OpenStruct)
        begin
          CakemailApiClient::UpdateTransactionalEmailTemplateTemplateContent.validate_raw(obj: struct)
          unless json_object.nil?
            return CakemailApiClient::UpdateTransactionalEmailTemplateTemplateContent.from_json(json_object: json_object)
          end

          return nil
        rescue StandardError
          # noop
        end
        begin
          CakemailApiClient::UpdateTransactionalEmailFromTemplate.validate_raw(obj: struct)
          unless json_object.nil?
            return CakemailApiClient::UpdateTransactionalEmailFromTemplate.from_json(json_object: json_object)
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
          return CakemailApiClient::UpdateTransactionalEmailTemplateTemplateContent.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        begin
          return CakemailApiClient::UpdateTransactionalEmailFromTemplate.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        raise("Passed value matched no type within the union, validation failed.")
      end
    end
  end
end
