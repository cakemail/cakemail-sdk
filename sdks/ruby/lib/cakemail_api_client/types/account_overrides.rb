# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class AccountOverrides
    # @return [Boolean] Whether reCAPTCHA verification is bypassed for forms
    attr_reader :bypass_recaptcha
    # @return [Boolean] Whether the mailing address is auto-injected into campaigns
    attr_reader :inject_address
    # @return [Boolean] Whether an unsubscribe link is auto-injected
    attr_reader :inject_unsubscribe_link
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param bypass_recaptcha [Boolean] Whether reCAPTCHA verification is bypassed for forms
    # @param inject_address [Boolean] Whether the mailing address is auto-injected into campaigns
    # @param inject_unsubscribe_link [Boolean] Whether an unsubscribe link is auto-injected
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AccountOverrides]
    def initialize(bypass_recaptcha:, inject_address:, inject_unsubscribe_link:, additional_properties: nil)
      @bypass_recaptcha = bypass_recaptcha
      @inject_address = inject_address
      @inject_unsubscribe_link = inject_unsubscribe_link
      @additional_properties = additional_properties
      @_field_set = {
        "bypass_recaptcha": bypass_recaptcha,
        "inject_address": inject_address,
        "inject_unsubscribe_link": inject_unsubscribe_link
      }
    end

    # Deserialize a JSON object to an instance of AccountOverrides
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AccountOverrides]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      bypass_recaptcha = struct["bypass_recaptcha"]
      inject_address = struct["inject_address"]
      inject_unsubscribe_link = struct["inject_unsubscribe_link"]
      new(
        bypass_recaptcha: bypass_recaptcha,
        inject_address: inject_address,
        inject_unsubscribe_link: inject_unsubscribe_link,
        additional_properties: struct
      )
    end

    # Serialize an instance of AccountOverrides to a JSON object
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
      obj.bypass_recaptcha.is_a?(Boolean) != false || raise("Passed value for field obj.bypass_recaptcha is not the expected type, validation failed.")
      obj.inject_address.is_a?(Boolean) != false || raise("Passed value for field obj.inject_address is not the expected type, validation failed.")
      obj.inject_unsubscribe_link.is_a?(Boolean) != false || raise("Passed value for field obj.inject_unsubscribe_link is not the expected type, validation failed.")
    end
  end
end
