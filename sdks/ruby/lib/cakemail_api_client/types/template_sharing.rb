# frozen_string_literal: true

require_relative "template_visibility_response"
require "ostruct"
require "json"

module CakemailApiClient
  class TemplateSharing
    # @return [Boolean]
    attr_reader :shared
    # @return [Array<CakemailApiClient::TemplateVisibilityResponse>]
    attr_reader :accounts
    # @return [Boolean]
    attr_reader :automatic
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param shared [Boolean]
    # @param accounts [Array<CakemailApiClient::TemplateVisibilityResponse>]
    # @param automatic [Boolean]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::TemplateSharing]
    def initialize(shared: OMIT, accounts: OMIT, automatic: OMIT, additional_properties: nil)
      @shared = shared if shared != OMIT
      @accounts = accounts if accounts != OMIT
      @automatic = automatic if automatic != OMIT
      @additional_properties = additional_properties
      @_field_set = { "shared": shared, "accounts": accounts, "automatic": automatic }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of TemplateSharing
    #
    # @param json_object [String]
    # @return [CakemailApiClient::TemplateSharing]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      shared = struct["shared"]
      accounts = parsed_json["accounts"]&.map do |v|
        v = v.to_json
        CakemailApiClient::TemplateVisibilityResponse.from_json(json_object: v)
      end
      automatic = struct["automatic"]
      new(
        shared: shared,
        accounts: accounts,
        automatic: automatic,
        additional_properties: struct
      )
    end

    # Serialize an instance of TemplateSharing to a JSON object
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
      obj.shared&.is_a?(Boolean) != false || raise("Passed value for field obj.shared is not the expected type, validation failed.")
      obj.accounts&.is_a?(Array) != false || raise("Passed value for field obj.accounts is not the expected type, validation failed.")
      obj.automatic&.is_a?(Boolean) != false || raise("Passed value for field obj.automatic is not the expected type, validation failed.")
    end
  end
end
