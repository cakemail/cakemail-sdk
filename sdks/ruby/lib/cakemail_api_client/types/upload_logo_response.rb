# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class UploadLogoResponse
    # @return [String]
    attr_reader :logo
    # @return [String]
    attr_reader :object
    # @return [Boolean]
    attr_reader :uploaded
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param logo [String]
    # @param object [String]
    # @param uploaded [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UploadLogoResponse]
    def initialize(logo:, object: OMIT, uploaded: OMIT, additional_properties: nil)
      @logo = logo
      @object = object if object != OMIT
      @uploaded = uploaded if uploaded != OMIT
      @additional_properties = additional_properties
      @_field_set = { "logo": logo, "object": object, "uploaded": uploaded }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UploadLogoResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UploadLogoResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      logo = struct["logo"]
      object = struct["object"]
      uploaded = struct["uploaded"]
      new(
        logo: logo,
        object: object,
        uploaded: uploaded,
        additional_properties: struct
      )
    end

    # Serialize an instance of UploadLogoResponse to a JSON object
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
      obj.logo.is_a?(String) != false || raise("Passed value for field obj.logo is not the expected type, validation failed.")
      obj.object&.is_a?(String) != false || raise("Passed value for field obj.object is not the expected type, validation failed.")
      obj.uploaded&.is_a?(Boolean) != false || raise("Passed value for field obj.uploaded is not the expected type, validation failed.")
    end
  end
end
