# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class Recaptcha
    # @return [String] Google reCaptcha secret key
    attr_reader :secret
    # @return [String] domain name hosting the form
    attr_reader :domain
    # @return [String] Google reCaptcha site key
    attr_reader :site_key
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param secret [String] Google reCaptcha secret key
    # @param domain [String] domain name hosting the form
    # @param site_key [String] Google reCaptcha site key
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::Recaptcha]
    def initialize(secret: OMIT, domain: OMIT, site_key: OMIT, additional_properties: nil)
      @secret = secret if secret != OMIT
      @domain = domain if domain != OMIT
      @site_key = site_key if site_key != OMIT
      @additional_properties = additional_properties
      @_field_set = { "secret": secret, "domain": domain, "site_key": site_key }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of Recaptcha
    #
    # @param json_object [String]
    # @return [CakemailApiClient::Recaptcha]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      secret = struct["secret"]
      domain = struct["domain"]
      site_key = struct["site_key"]
      new(
        secret: secret,
        domain: domain,
        site_key: site_key,
        additional_properties: struct
      )
    end

    # Serialize an instance of Recaptcha to a JSON object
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
      obj.secret&.is_a?(String) != false || raise("Passed value for field obj.secret is not the expected type, validation failed.")
      obj.domain&.is_a?(String) != false || raise("Passed value for field obj.domain is not the expected type, validation failed.")
      obj.site_key&.is_a?(String) != false || raise("Passed value for field obj.site_key is not the expected type, validation failed.")
    end
  end
end
