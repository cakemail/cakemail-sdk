# frozen_string_literal: true

require_relative "form_submission_status"
require "ostruct"
require "json"

module CakemailApiClient
  class SubmitFormResponse
    # @return [String] Object type
    attr_reader :object
    # @return [CakemailApiClient::FormSubmissionStatus] Status of the form submission
    attr_reader :status
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param object [String] Object type
    # @param status [CakemailApiClient::FormSubmissionStatus] Status of the form submission
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SubmitFormResponse]
    def initialize(status:, object: OMIT, additional_properties: nil)
      @object = object if object != OMIT
      @status = status
      @additional_properties = additional_properties
      @_field_set = { "object": object, "status": status }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SubmitFormResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SubmitFormResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      object = struct["object"]
      status = struct["status"]
      new(
        object: object,
        status: status,
        additional_properties: struct
      )
    end

    # Serialize an instance of SubmitFormResponse to a JSON object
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
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.status.is_a?(CakemailApiClient::FormSubmissionStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
    end
  end
end
