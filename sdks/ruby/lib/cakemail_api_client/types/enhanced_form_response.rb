# frozen_string_literal: true

require_relative "form_branding"
require_relative "form_user"
require_relative "recaptcha"
require_relative "enhanced_form_content"
require "ostruct"
require "json"

module CakemailApiClient
  class EnhancedFormResponse
    # @return [String] Unique identifier for the subscription form endpoint
    attr_reader :id
    # @return [Integer] List ID
    attr_reader :list_id
    # @return [Boolean] Whether the subscription form is enabled
    attr_reader :enabled
    # @return [String] Name of the subscription form
    attr_reader :name
    # @return [String] URL to redirect to after form submission
    attr_reader :post_redirect_url
    # @return [Boolean] Whether to use double opt-in
    attr_reader :double_opt_in
    # @return [String] URL to redirect to after double opt-in
    attr_reader :double_opt_in_redirect_url
    # @return [String] URL to render the public published content of the form
    attr_reader :published_url
    # @return [String] URL to submit the form to
    attr_reader :submission_url
    # @return [Boolean] Whether to process the form asynchronously
    attr_reader :async_processing
    # @return [CakemailApiClient::FormBranding] Branding type - either 'smart' or 'basic'
    attr_reader :branding
    # @return [Integer] Date and time the form was created
    attr_reader :created_on
    # @return [Integer] Date and time the form was last updated
    attr_reader :updated_on
    # @return [Integer] Date and time the form was published
    attr_reader :published_on
    # @return [CakemailApiClient::FormUser] User who last edited the form
    attr_reader :edited_by
    # @return [String] Thumbnail URL
    attr_reader :thumbnail_url
    # @return [CakemailApiClient::Recaptcha] reCaptcha
    attr_reader :recaptcha
    # @return [String] Description of the subscription form
    attr_reader :description
    # @return [Array<String>] Tags of the subscription form
    attr_reader :tags
    # @return [CakemailApiClient::EnhancedFormContent] Content of the form
    attr_reader :content
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier for the subscription form endpoint
    # @param list_id [Integer] List ID
    # @param enabled [Boolean] Whether the subscription form is enabled
    # @param name [String] Name of the subscription form
    # @param post_redirect_url [String] URL to redirect to after form submission
    # @param double_opt_in [Boolean] Whether to use double opt-in
    # @param double_opt_in_redirect_url [String] URL to redirect to after double opt-in
    # @param published_url [String] URL to render the public published content of the form
    # @param submission_url [String] URL to submit the form to
    # @param async_processing [Boolean] Whether to process the form asynchronously
    # @param branding [CakemailApiClient::FormBranding] Branding type - either 'smart' or 'basic'
    # @param created_on [Integer] Date and time the form was created
    # @param updated_on [Integer] Date and time the form was last updated
    # @param published_on [Integer] Date and time the form was published
    # @param edited_by [CakemailApiClient::FormUser] User who last edited the form
    # @param thumbnail_url [String] Thumbnail URL
    # @param recaptcha [CakemailApiClient::Recaptcha] reCaptcha
    # @param description [String] Description of the subscription form
    # @param tags [Array<String>] Tags of the subscription form
    # @param content [CakemailApiClient::EnhancedFormContent] Content of the form
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::EnhancedFormResponse]
    def initialize(id:, list_id: OMIT, enabled: OMIT, name: OMIT, post_redirect_url: OMIT, double_opt_in: OMIT,
                   double_opt_in_redirect_url: OMIT, published_url: OMIT, submission_url: OMIT, async_processing: OMIT, branding: OMIT, created_on: OMIT, updated_on: OMIT, published_on: OMIT, edited_by: OMIT, thumbnail_url: OMIT, recaptcha: OMIT, description: OMIT, tags: OMIT, content: OMIT, additional_properties: nil)
      @id = id
      @list_id = list_id if list_id != OMIT
      @enabled = enabled if enabled != OMIT
      @name = name if name != OMIT
      @post_redirect_url = post_redirect_url if post_redirect_url != OMIT
      @double_opt_in = double_opt_in if double_opt_in != OMIT
      @double_opt_in_redirect_url = double_opt_in_redirect_url if double_opt_in_redirect_url != OMIT
      @published_url = published_url if published_url != OMIT
      @submission_url = submission_url if submission_url != OMIT
      @async_processing = async_processing if async_processing != OMIT
      @branding = branding if branding != OMIT
      @created_on = created_on if created_on != OMIT
      @updated_on = updated_on if updated_on != OMIT
      @published_on = published_on if published_on != OMIT
      @edited_by = edited_by if edited_by != OMIT
      @thumbnail_url = thumbnail_url if thumbnail_url != OMIT
      @recaptcha = recaptcha if recaptcha != OMIT
      @description = description if description != OMIT
      @tags = tags if tags != OMIT
      @content = content if content != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "list_id": list_id,
        "enabled": enabled,
        "name": name,
        "post_redirect_url": post_redirect_url,
        "double_opt_in": double_opt_in,
        "double_opt_in_redirect_url": double_opt_in_redirect_url,
        "published_url": published_url,
        "submission_url": submission_url,
        "async_processing": async_processing,
        "branding": branding,
        "created_on": created_on,
        "updated_on": updated_on,
        "published_on": published_on,
        "edited_by": edited_by,
        "thumbnail_url": thumbnail_url,
        "recaptcha": recaptcha,
        "description": description,
        "tags": tags,
        "content": content
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of EnhancedFormResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::EnhancedFormResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      list_id = struct["list_id"]
      enabled = struct["enabled"]
      name = struct["name"]
      post_redirect_url = struct["post_redirect_url"]
      double_opt_in = struct["double_opt_in"]
      double_opt_in_redirect_url = struct["double_opt_in_redirect_url"]
      published_url = struct["published_url"]
      submission_url = struct["submission_url"]
      async_processing = struct["async_processing"]
      branding = struct["branding"]
      created_on = struct["created_on"]
      updated_on = struct["updated_on"]
      published_on = struct["published_on"]
      if parsed_json["edited_by"].nil?
        edited_by = nil
      else
        edited_by = parsed_json["edited_by"].to_json
        edited_by = CakemailApiClient::FormUser.from_json(json_object: edited_by)
      end
      thumbnail_url = struct["thumbnail_url"]
      if parsed_json["recaptcha"].nil?
        recaptcha = nil
      else
        recaptcha = parsed_json["recaptcha"].to_json
        recaptcha = CakemailApiClient::Recaptcha.from_json(json_object: recaptcha)
      end
      description = struct["description"]
      tags = struct["tags"]
      if parsed_json["content"].nil?
        content = nil
      else
        content = parsed_json["content"].to_json
        content = CakemailApiClient::EnhancedFormContent.from_json(json_object: content)
      end
      new(
        id: id,
        list_id: list_id,
        enabled: enabled,
        name: name,
        post_redirect_url: post_redirect_url,
        double_opt_in: double_opt_in,
        double_opt_in_redirect_url: double_opt_in_redirect_url,
        published_url: published_url,
        submission_url: submission_url,
        async_processing: async_processing,
        branding: branding,
        created_on: created_on,
        updated_on: updated_on,
        published_on: published_on,
        edited_by: edited_by,
        thumbnail_url: thumbnail_url,
        recaptcha: recaptcha,
        description: description,
        tags: tags,
        content: content,
        additional_properties: struct
      )
    end

    # Serialize an instance of EnhancedFormResponse to a JSON object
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
      obj.list_id&.is_a?(Integer) != false || raise("Passed value for field obj.list_id is not the expected type, validation failed.")
      obj.enabled&.is_a?(Boolean) != false || raise("Passed value for field obj.enabled is not the expected type, validation failed.")
      obj.name&.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.post_redirect_url&.is_a?(String) != false || raise("Passed value for field obj.post_redirect_url is not the expected type, validation failed.")
      obj.double_opt_in&.is_a?(Boolean) != false || raise("Passed value for field obj.double_opt_in is not the expected type, validation failed.")
      obj.double_opt_in_redirect_url&.is_a?(String) != false || raise("Passed value for field obj.double_opt_in_redirect_url is not the expected type, validation failed.")
      obj.published_url&.is_a?(String) != false || raise("Passed value for field obj.published_url is not the expected type, validation failed.")
      obj.submission_url&.is_a?(String) != false || raise("Passed value for field obj.submission_url is not the expected type, validation failed.")
      obj.async_processing&.is_a?(Boolean) != false || raise("Passed value for field obj.async_processing is not the expected type, validation failed.")
      obj.branding&.is_a?(CakemailApiClient::FormBranding) != false || raise("Passed value for field obj.branding is not the expected type, validation failed.")
      obj.created_on&.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.updated_on&.is_a?(Integer) != false || raise("Passed value for field obj.updated_on is not the expected type, validation failed.")
      obj.published_on&.is_a?(Integer) != false || raise("Passed value for field obj.published_on is not the expected type, validation failed.")
      obj.edited_by.nil? || CakemailApiClient::FormUser.validate_raw(obj: obj.edited_by)
      obj.thumbnail_url&.is_a?(String) != false || raise("Passed value for field obj.thumbnail_url is not the expected type, validation failed.")
      obj.recaptcha.nil? || CakemailApiClient::Recaptcha.validate_raw(obj: obj.recaptcha)
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
      obj.tags&.is_a?(Array) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      obj.content.nil? || CakemailApiClient::EnhancedFormContent.validate_raw(obj: obj.content)
    end
  end
end
