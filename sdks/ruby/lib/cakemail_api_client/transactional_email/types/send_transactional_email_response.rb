# frozen_string_literal: true

require "json"
require_relative "../../types/send_transactional_email_template_response"
require_relative "../../types/transactional_email_send_response"

module CakemailApiClient
  class TransactionalEmail
    class SendTransactionalEmailResponse
      # Deserialize a JSON object to an instance of SendTransactionalEmailResponse
      #
      # @param json_object [String]
      # @return [CakemailApiClient::TransactionalEmail::SendTransactionalEmailResponse]
      def self.from_json(json_object:)
        struct = JSON.parse(json_object, object_class: OpenStruct)
        begin
          CakemailApiClient::SendTransactionalEmailTemplateResponse.validate_raw(obj: struct)
          unless json_object.nil?
            return CakemailApiClient::SendTransactionalEmailTemplateResponse.from_json(json_object: json_object)
          end

          return nil
        rescue StandardError
          # noop
        end
        begin
          CakemailApiClient::TransactionalEmailSendResponse.validate_raw(obj: struct)
          unless json_object.nil?
            return CakemailApiClient::TransactionalEmailSendResponse.from_json(json_object: json_object)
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
          return CakemailApiClient::SendTransactionalEmailTemplateResponse.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        begin
          return CakemailApiClient::TransactionalEmailSendResponse.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        raise("Passed value matched no type within the union, validation failed.")
      end
    end
  end
end
