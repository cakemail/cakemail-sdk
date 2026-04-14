# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class TemplateVisibilityResponse
    # @return [Integer]
    attr_reader :account_id
    # @return [Boolean]
    attr_reader :visible
    # @return [String]
    attr_reader :company_name
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param account_id [Integer]
    # @param visible [Boolean]
    # @param company_name [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TemplateVisibilityResponse]
    def initialize(account_id:, visible:, company_name: OMIT, additional_properties: nil)
      @account_id = account_id
      @visible = visible
      @company_name = company_name if company_name != OMIT
      @additional_properties = additional_properties
      @_field_set = { "account_id": account_id, "visible": visible, "company_name": company_name }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of TemplateVisibilityResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TemplateVisibilityResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      account_id = struct["account_id"]
      visible = struct["visible"]
      company_name = struct["company_name"]
      new(
        account_id: account_id,
        visible: visible,
        company_name: company_name,
        additional_properties: struct
      )
    end

    # Serialize an instance of TemplateVisibilityResponse to a JSON object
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
      obj.account_id.is_a?(Integer) != false || raise("Passed value for field obj.account_id is not the expected type, validation failed.")
      obj.visible.is_a?(Boolean) != false || raise("Passed value for field obj.visible is not the expected type, validation failed.")
      obj.company_name&.is_a?(String) != false || raise("Passed value for field obj.company_name is not the expected type, validation failed.")
    end
  end
end
