# frozen_string_literal: true

require_relative "custom_attribute"
require "ostruct"
require "json"

module CakemailApiClient
  class ImportContactData
    # @return [String] Contact's email address
    attr_reader :email
    # @return [Array<CakemailApiClient::CustomAttribute>] Custom attributes to set on the contact
    attr_reader :custom_attributes
    # @return [Array<String>] Tags to assign to the contact
    attr_reader :tags
    # @return [Array<String>] Interests to assign to the contact
    attr_reader :interests
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param email [String] Contact's email address
    # @param custom_attributes [Array<CakemailApiClient::CustomAttribute>] Custom attributes to set on the contact
    # @param tags [Array<String>] Tags to assign to the contact
    # @param interests [Array<String>] Interests to assign to the contact
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ImportContactData]
    def initialize(email:, custom_attributes: OMIT, tags: OMIT, interests: OMIT, additional_properties: nil)
      @email = email
      @custom_attributes = custom_attributes if custom_attributes != OMIT
      @tags = tags if tags != OMIT
      @interests = interests if interests != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "email": email,
        "custom_attributes": custom_attributes,
        "tags": tags,
        "interests": interests
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ImportContactData
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ImportContactData]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      email = struct["email"]
      custom_attributes = parsed_json["custom_attributes"]&.map do |v|
        v = v.to_json
        CakemailApiClient::CustomAttribute.from_json(json_object: v)
      end
      tags = struct["tags"]
      interests = struct["interests"]
      new(
        email: email,
        custom_attributes: custom_attributes,
        tags: tags,
        interests: interests,
        additional_properties: struct
      )
    end

    # Serialize an instance of ImportContactData to a JSON object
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
      obj.custom_attributes&.is_a?(Array) != false || raise("Passed value for field obj.custom_attributes is not the expected type, validation failed.")
      obj.tags&.is_a?(Array) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      obj.interests&.is_a?(Array) != false || raise("Passed value for field obj.interests is not the expected type, validation failed.")
    end
  end
end
