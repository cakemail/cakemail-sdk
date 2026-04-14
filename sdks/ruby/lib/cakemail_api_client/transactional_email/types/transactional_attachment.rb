# frozen_string_literal: true

require "json"
require_relative "../../types/email_attachment"

module CakemailApiClient
  class TransactionalEmail
    # One or more file attachments
    class TransactionalAttachment
      # Deserialize a JSON object to an instance of TransactionalAttachment
      #
      # @param json_object [String]
      # @return [CakemailApiClient::TransactionalEmail::TransactionalAttachment]
      def self.from_json(json_object:)
        struct = JSON.parse(json_object, object_class: OpenStruct)
        begin
          CakemailApiClient::EmailAttachment.validate_raw(obj: struct)
          return CakemailApiClient::EmailAttachment.from_json(json_object: json_object) unless json_object.nil?

          return nil
        rescue StandardError
          # noop
        end
        begin
          struct.is_a?(Array) != false || raise("Passed value for field struct is not the expected type, validation failed.")
          return nil if json_object.nil?

          return json_object&.map do |v|
                   v = v.to_json
                   CakemailApiClient::EmailAttachment.from_json(json_object: v)
                 end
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
          return CakemailApiClient::EmailAttachment.validate_raw(obj: obj)
        rescue StandardError
          # noop
        end
        begin
          return obj.is_a?(Array) != false || raise("Passed value for field obj is not the expected type, validation failed.")
        rescue StandardError
          # noop
        end
        raise("Passed value matched no type within the union, validation failed.")
      end
    end
  end
end
