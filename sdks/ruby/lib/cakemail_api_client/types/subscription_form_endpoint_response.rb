# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class SubscriptionFormEndpointResponse
    # @return [String] Unique identifier for the subscription form endpoint
    attr_reader :id
    # @return [Boolean] Whether the subscription form is enabled
    attr_reader :enabled
    # @return [String] Name of the subscription form
    attr_reader :name
    # @return [String] reCaptcha Domain
    attr_reader :domain
    # @return [String] reCaptcha Secret key
    attr_reader :secret
    # @return [String] URL to redirect to after form submission
    attr_reader :post_redirect_url
    # @return [Boolean] Whether to use double opt-in
    attr_reader :double_opt_in
    # @return [String] URL to redirect to after double opt-in
    attr_reader :double_opt_in_redirect_url
    # @return [String] URL to submit the form to
    attr_reader :submission_url
    # @return [Boolean] Whether to process the form asynchronously
    attr_reader :async_processing
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier for the subscription form endpoint
    # @param enabled [Boolean] Whether the subscription form is enabled
    # @param name [String] Name of the subscription form
    # @param domain [String] reCaptcha Domain
    # @param secret [String] reCaptcha Secret key
    # @param post_redirect_url [String] URL to redirect to after form submission
    # @param double_opt_in [Boolean] Whether to use double opt-in
    # @param double_opt_in_redirect_url [String] URL to redirect to after double opt-in
    # @param submission_url [String] URL to submit the form to
    # @param async_processing [Boolean] Whether to process the form asynchronously
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SubscriptionFormEndpointResponse]
    def initialize(id:, enabled:, name: OMIT, domain: OMIT, secret: OMIT, post_redirect_url: OMIT, double_opt_in: OMIT,
                   double_opt_in_redirect_url: OMIT, submission_url: OMIT, async_processing: OMIT, additional_properties: nil)
      @id = id
      @enabled = enabled
      @name = name if name != OMIT
      @domain = domain if domain != OMIT
      @secret = secret if secret != OMIT
      @post_redirect_url = post_redirect_url if post_redirect_url != OMIT
      @double_opt_in = double_opt_in if double_opt_in != OMIT
      @double_opt_in_redirect_url = double_opt_in_redirect_url if double_opt_in_redirect_url != OMIT
      @submission_url = submission_url if submission_url != OMIT
      @async_processing = async_processing if async_processing != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "enabled": enabled,
        "name": name,
        "domain": domain,
        "secret": secret,
        "post_redirect_url": post_redirect_url,
        "double_opt_in": double_opt_in,
        "double_opt_in_redirect_url": double_opt_in_redirect_url,
        "submission_url": submission_url,
        "async_processing": async_processing
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SubscriptionFormEndpointResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SubscriptionFormEndpointResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      enabled = struct["enabled"]
      name = struct["name"]
      domain = struct["domain"]
      secret = struct["secret"]
      post_redirect_url = struct["post_redirect_url"]
      double_opt_in = struct["double_opt_in"]
      double_opt_in_redirect_url = struct["double_opt_in_redirect_url"]
      submission_url = struct["submission_url"]
      async_processing = struct["async_processing"]
      new(
        id: id,
        enabled: enabled,
        name: name,
        domain: domain,
        secret: secret,
        post_redirect_url: post_redirect_url,
        double_opt_in: double_opt_in,
        double_opt_in_redirect_url: double_opt_in_redirect_url,
        submission_url: submission_url,
        async_processing: async_processing,
        additional_properties: struct
      )
    end

    # Serialize an instance of SubscriptionFormEndpointResponse to a JSON object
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
      obj.enabled.is_a?(Boolean) != false || raise("Passed value for field obj.enabled is not the expected type, validation failed.")
      obj.name&.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.domain&.is_a?(String) != false || raise("Passed value for field obj.domain is not the expected type, validation failed.")
      obj.secret&.is_a?(String) != false || raise("Passed value for field obj.secret is not the expected type, validation failed.")
      obj.post_redirect_url&.is_a?(String) != false || raise("Passed value for field obj.post_redirect_url is not the expected type, validation failed.")
      obj.double_opt_in&.is_a?(Boolean) != false || raise("Passed value for field obj.double_opt_in is not the expected type, validation failed.")
      obj.double_opt_in_redirect_url&.is_a?(String) != false || raise("Passed value for field obj.double_opt_in_redirect_url is not the expected type, validation failed.")
      obj.submission_url&.is_a?(String) != false || raise("Passed value for field obj.submission_url is not the expected type, validation failed.")
      obj.async_processing&.is_a?(Boolean) != false || raise("Passed value for field obj.async_processing is not the expected type, validation failed.")
    end
  end
end
