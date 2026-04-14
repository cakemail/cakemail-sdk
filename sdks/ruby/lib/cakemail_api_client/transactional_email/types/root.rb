# frozen_string_literal: true

require "json"
require_relative "../../types/send_transactional_email_to_contact_id"
require_relative "../../types/send_transactional_email_to_address"

module CakemailApiClient
  class TransactionalEmail
    class Root
      # Deserialize a JSON object to an instance of Root
      #
      # @param json_object [String]
      # @return [CakemailApiClient::TransactionalEmail::Root]
      def self.from_json(json_object:)
        struct = JSON.parse(json_object, object_class: OpenStruct)
        begin
          CakemailApiClient::SendTransactionalEmailToContactId.validate_raw(obj: struct)
          unless json_object.nil?
            return CakemailApiClient::SendTransactionalEmailToContactId.from_json(json_object: json_object)
          end

          return nil
        rescue StandardError
          # noop
        end
        begin
          CakemailApiClient::SendTransactionalEmailToAddress.validate_raw(obj: struct)
          unless json_object.nil?
            return CakemailApiClient::SendTransactionalEmailToAddress.from_json(json_object: json_object)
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
          return CakemailApiClient::SendTransactionalEmailToContactId.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        begin
          return CakemailApiClient::SendTransactionalEmailToAddress.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        raise("Passed value matched no type within the union, validation failed.")
      end
    end
  end
end
