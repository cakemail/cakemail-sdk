# frozen_string_literal: true

require_relative "submit_email_api_status"
require "ostruct"
require "json"

module CakemailApiClient
  class SubmittedEmailResponse
    # @return [String] Unique identifier of the submitted email
    attr_reader :id
    # @return [CakemailApiClient::SubmitEmailApiStatus] Submission status of the email
    attr_reader :status
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier of the submitted email
    # @param status [CakemailApiClient::SubmitEmailApiStatus] Submission status of the email
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SubmittedEmailResponse]
    def initialize(id:, status:, additional_properties: nil)
      @id = id
      @status = status
      @additional_properties = additional_properties
      @_field_set = { "id": id, "status": status }
    end

    # Deserialize a JSON object to an instance of SubmittedEmailResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SubmittedEmailResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      status = struct["status"]
      new(
        id: id,
        status: status,
        additional_properties: struct
      )
    end

    # Serialize an instance of SubmittedEmailResponse to a JSON object
    #
    # @return [String]
    def to_json(*_args)
      @_field_set&.to_json
    end

    # Leveraged for Union-type generation, validate_raw attempts to parse the given
    #  hash and check each fields type against the current object's property
    #  definitions.
    #
    # @param obj [Object]
    # @return [Void]
    def self.validate_raw(obj:)
      obj.id.is_a?(String) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.status.is_a?(CakemailApiClient::SubmitEmailApiStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
    end
  end
end
