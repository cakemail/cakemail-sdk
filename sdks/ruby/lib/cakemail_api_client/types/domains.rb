# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class Domains
    # @return [String] Custom bounce domain for email delivery
    attr_reader :bounce
    # @return [String] Custom domain for tracking links
    attr_reader :tracking
    # @return [String] Custom domain for forward-to-a-friend links
    attr_reader :forward
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param bounce [String] Custom bounce domain for email delivery
    # @param tracking [String] Custom domain for tracking links
    # @param forward [String] Custom domain for forward-to-a-friend links
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::Domains]
    def initialize(bounce: OMIT, tracking: OMIT, forward: OMIT, additional_properties: nil)
      @bounce = bounce if bounce != OMIT
      @tracking = tracking if tracking != OMIT
      @forward = forward if forward != OMIT
      @additional_properties = additional_properties
      @_field_set = { "bounce": bounce, "tracking": tracking, "forward": forward }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of Domains
    #
    # @param json_object [String]
    # @return [CakemailApiClient::Domains]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      bounce = struct["bounce"]
      tracking = struct["tracking"]
      forward = struct["forward"]
      new(
        bounce: bounce,
        tracking: tracking,
        forward: forward,
        additional_properties: struct
      )
    end

    # Serialize an instance of Domains to a JSON object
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
      obj.bounce&.is_a?(String) != false || raise("Passed value for field obj.bounce is not the expected type, validation failed.")
      obj.tracking&.is_a?(String) != false || raise("Passed value for field obj.tracking is not the expected type, validation failed.")
      obj.forward&.is_a?(String) != false || raise("Passed value for field obj.forward is not the expected type, validation failed.")
    end
  end
end
