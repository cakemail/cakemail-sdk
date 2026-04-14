# frozen_string_literal: true
require "json"
require "date"

module CakemailApiClient
# Time of the first engagement (open or click)
  class EmailApiSummaryItemFirstEngagementTime


# Deserialize a JSON object to an instance of
#  EmailApiSummaryItemFirstEngagementTime
    #
    # @param json_object [String] 
    # @return [CakemailApiClient::EmailApiSummaryItemFirstEngagementTime]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      begin
        struct.is_a?(Integer) != false || raise("Passed value for field struct is not the expected type, validation failed.")
        unless json_object.nil?
  return json_object
else
  return nil
end
      rescue StandardError
        # noop
      end
      begin
        struct.is_a?(DateTime) != false || raise("Passed value for field struct is not the expected type, validation failed.")
        unless json_object.nil?
  return unless json_object.nil?
  DateTime.parse(json_object)
else
  nil
end
else
  return nil
end
      rescue StandardError
        # noop
      end
 return struct
    end
# Leveraged for Union-type generation, validate_raw attempts to parse the given
#  hash and check each fields type against the current object's property
#  definitions.
    #
    # @param obj [Object] 
    # @return [Void]
    def self.validate_raw(obj:)
      begin
        return obj.is_a?(Integer) != false || raise("Passed value for field obj is not the expected type, validation failed.")
      rescue StandardError
        # noop
      end
      begin
        return obj.is_a?(DateTime) != false || raise("Passed value for field obj is not the expected type, validation failed.")
      rescue StandardError
        # noop
      end
      raise("Passed value matched no type within the union, validation failed.")
    end
  end
end