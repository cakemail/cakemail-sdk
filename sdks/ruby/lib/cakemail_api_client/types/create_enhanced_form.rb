# frozen_string_literal: true

require_relative "recaptcha"
require_relative "enhanced_form_content"
require_relative "form_branding"
require "ostruct"
require "json"

module CakemailApiClient
  class CreateEnhancedForm
    # @return [String] Description of the form
    attr_reader :description
    # @return [Array<String>] Tags of the form
    attr_reader :tags
    # @return [String] Instead of the usual API reply, redirect to this URL when submitting the form.
    attr_reader :post_redirect_url
    # @return [String] Redirect to this URL after the double opt in callback.
    attr_reader :double_opt_in_redirect_url
    # @return [String]
    attr_reader :type
    # @return [Integer] List ID
    attr_reader :list_id
    # @return [String] Name of the form
    attr_reader :name
    # @return [CakemailApiClient::Recaptcha] Recaptcha configuration
    attr_reader :recaptcha
    # @return [CakemailApiClient::EnhancedFormContent] Content of the form
    attr_reader :content
    # @return [CakemailApiClient::FormBranding] Branding type - either 'smart' or 'basic'
    attr_reader :branding
    # @return [Boolean] Whether to use double opt in
    attr_reader :double_opt_in
    # @return [Boolean] Whether to process the form submission asynchronously.
    attr_reader :async_processing
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param description [String] Description of the form
    # @param tags [Array<String>] Tags of the form
    # @param post_redirect_url [String] Instead of the usual API reply, redirect to this URL when submitting the form.
    # @param double_opt_in_redirect_url [String] Redirect to this URL after the double opt in callback.
    # @param type [String]
    # @param list_id [Integer] List ID
    # @param name [String] Name of the form
    # @param recaptcha [CakemailApiClient::Recaptcha] Recaptcha configuration
    # @param content [CakemailApiClient::EnhancedFormContent] Content of the form
    # @param branding [CakemailApiClient::FormBranding] Branding type - either 'smart' or 'basic'
    # @param double_opt_in [Boolean] Whether to use double opt in
    # @param async_processing [Boolean] Whether to process the form submission asynchronously.
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CreateEnhancedForm]
    def initialize(list_id:, name:, description: OMIT, tags: OMIT, post_redirect_url: OMIT, double_opt_in_redirect_url: OMIT,
                   type: OMIT, recaptcha: OMIT, content: OMIT, branding: OMIT, double_opt_in: OMIT, async_processing: OMIT, additional_properties: nil)
      @description = description if description != OMIT
      @tags = tags if tags != OMIT
      @post_redirect_url = post_redirect_url if post_redirect_url != OMIT
      @double_opt_in_redirect_url = double_opt_in_redirect_url if double_opt_in_redirect_url != OMIT
      @type = type if type != OMIT
      @list_id = list_id
      @name = name
      @recaptcha = recaptcha if recaptcha != OMIT
      @content = content if content != OMIT
      @branding = branding if branding != OMIT
      @double_opt_in = double_opt_in if double_opt_in != OMIT
      @async_processing = async_processing if async_processing != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "description": description,
        "tags": tags,
        "post_redirect_url": post_redirect_url,
        "double_opt_in_redirect_url": double_opt_in_redirect_url,
        "type": type,
        "list_id": list_id,
        "name": name,
        "recaptcha": recaptcha,
        "content": content,
        "branding": branding,
        "double_opt_in": double_opt_in,
        "async_processing": async_processing
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CreateEnhancedForm
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CreateEnhancedForm]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      description = struct["description"]
      tags = struct["tags"]
      post_redirect_url = struct["post_redirect_url"]
      double_opt_in_redirect_url = struct["double_opt_in_redirect_url"]
      type = struct["type"]
      list_id = struct["list_id"]
      name = struct["name"]
      if parsed_json["recaptcha"].nil?
        recaptcha = nil
      else
        recaptcha = parsed_json["recaptcha"].to_json
        recaptcha = CakemailApiClient::Recaptcha.from_json(json_object: recaptcha)
      end
      if parsed_json["content"].nil?
        content = nil
      else
        content = parsed_json["content"].to_json
        content = CakemailApiClient::EnhancedFormContent.from_json(json_object: content)
      end
      branding = struct["branding"]
      double_opt_in = struct["double_opt_in"]
      async_processing = struct["async_processing"]
      new(
        description: description,
        tags: tags,
        post_redirect_url: post_redirect_url,
        double_opt_in_redirect_url: double_opt_in_redirect_url,
        type: type,
        list_id: list_id,
        name: name,
        recaptcha: recaptcha,
        content: content,
        branding: branding,
        double_opt_in: double_opt_in,
        async_processing: async_processing,
        additional_properties: struct
      )
    end

    # Serialize an instance of CreateEnhancedForm to a JSON object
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
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
      obj.tags&.is_a?(Array) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      obj.post_redirect_url&.is_a?(String) != false || raise("Passed value for field obj.post_redirect_url is not the expected type, validation failed.")
      obj.double_opt_in_redirect_url&.is_a?(String) != false || raise("Passed value for field obj.double_opt_in_redirect_url is not the expected type, validation failed.")
      obj.type&.is_a?(String) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.list_id.is_a?(Integer) != false || raise("Passed value for field obj.list_id is not the expected type, validation failed.")
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.recaptcha.nil? || CakemailApiClient::Recaptcha.validate_raw(obj: obj.recaptcha)
      obj.content.nil? || CakemailApiClient::EnhancedFormContent.validate_raw(obj: obj.content)
      obj.branding&.is_a?(CakemailApiClient::FormBranding) != false || raise("Passed value for field obj.branding is not the expected type, validation failed.")
      obj.double_opt_in&.is_a?(Boolean) != false || raise("Passed value for field obj.double_opt_in is not the expected type, validation failed.")
      obj.async_processing&.is_a?(Boolean) != false || raise("Passed value for field obj.async_processing is not the expected type, validation failed.")
    end
  end
end
