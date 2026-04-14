# frozen_string_literal: true

require_relative "languages"
require "ostruct"
require "json"

module CakemailApiClient
  class BodySubmitForm
    # @return [String]
    attr_reader :email
    # @return [CakemailApiClient::Languages]
    attr_reader :language
    # @return [String]
    attr_reader :g_recaptcha_response
    # @return [Hash{String => Object}]
    attr_reader :interests
    # @return [Hash{String => Object}]
    attr_reader :tags
    # @return [Hash{String => Object}]
    attr_reader :custom_attributes
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email [String]
    # @param language [CakemailApiClient::Languages]
    # @param g_recaptcha_response [String]
    # @param interests [Hash{String => Object}]
    # @param tags [Hash{String => Object}]
    # @param custom_attributes [Hash{String => Object}]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::BodySubmitForm]
    def initialize(email:, language: OMIT, g_recaptcha_response: OMIT, interests: OMIT, tags: OMIT,
                   custom_attributes: OMIT, additional_properties: nil)
      @email = email
      @language = language if language != OMIT
      @g_recaptcha_response = g_recaptcha_response if g_recaptcha_response != OMIT
      @interests = interests if interests != OMIT
      @tags = tags if tags != OMIT
      @custom_attributes = custom_attributes if custom_attributes != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "email": email,
        "language": language,
        "g-recaptcha-response": g_recaptcha_response,
        "interests": interests,
        "tags": tags,
        "custom_attributes": custom_attributes
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of BodySubmitForm
    #
    # @param json_object [String]
    # @return [CakemailApiClient::BodySubmitForm]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      email = struct["email"]
      language = struct["language"]
      g_recaptcha_response = struct["g-recaptcha-response"]
      interests = struct["interests"]
      tags = struct["tags"]
      custom_attributes = struct["custom_attributes"]
      new(
        email: email,
        language: language,
        g_recaptcha_response: g_recaptcha_response,
        interests: interests,
        tags: tags,
        custom_attributes: custom_attributes,
        additional_properties: struct
      )
    end

    # Serialize an instance of BodySubmitForm to a JSON object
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
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.language&.is_a?(CakemailApiClient::Languages) != false || raise("Passed value for field obj.language is not the expected type, validation failed.")
      obj.g_recaptcha_response&.is_a?(String) != false || raise("Passed value for field obj.g_recaptcha_response is not the expected type, validation failed.")
      obj.interests&.is_a?(Hash) != false || raise("Passed value for field obj.interests is not the expected type, validation failed.")
      obj.tags&.is_a?(Hash) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      obj.custom_attributes&.is_a?(Hash) != false || raise("Passed value for field obj.custom_attributes is not the expected type, validation failed.")
    end
  end
end
