# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class DomainsFullResponse
    # @return [String] Authentication domain
    attr_reader :auth
    # @return [String] Bounce handling domain
    attr_reader :bounce
    # @return [String] DKIM signing domain
    attr_reader :dkim
    # @return [String] Link tracking domain
    attr_reader :tracking
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param auth [String] Authentication domain
    # @param bounce [String] Bounce handling domain
    # @param dkim [String] DKIM signing domain
    # @param tracking [String] Link tracking domain
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DomainsFullResponse]
    def initialize(auth:, bounce:, dkim:, tracking:, additional_properties: nil)
      @auth = auth
      @bounce = bounce
      @dkim = dkim
      @tracking = tracking
      @additional_properties = additional_properties
      @_field_set = { "auth": auth, "bounce": bounce, "dkim": dkim, "tracking": tracking }
    end

    # Deserialize a JSON object to an instance of DomainsFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DomainsFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      auth = struct["auth"]
      bounce = struct["bounce"]
      dkim = struct["dkim"]
      tracking = struct["tracking"]
      new(
        auth: auth,
        bounce: bounce,
        dkim: dkim,
        tracking: tracking,
        additional_properties: struct
      )
    end

    # Serialize an instance of DomainsFullResponse to a JSON object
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
      obj.auth.is_a?(String) != false || raise("Passed value for field obj.auth is not the expected type, validation failed.")
      obj.bounce.is_a?(String) != false || raise("Passed value for field obj.bounce is not the expected type, validation failed.")
      obj.dkim.is_a?(String) != false || raise("Passed value for field obj.dkim is not the expected type, validation failed.")
      obj.tracking.is_a?(String) != false || raise("Passed value for field obj.tracking is not the expected type, validation failed.")
    end
  end
end
