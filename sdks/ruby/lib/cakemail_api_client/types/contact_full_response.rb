# frozen_string_literal: true

require_relative "custom_attributes_data_response"
require "ostruct"
require "json"

module CakemailApiClient
  class ContactFullResponse
    # @return [Integer] Unique contact identifier
    attr_reader :id
    # @return [String] Contact email address
    attr_reader :email
    # @return [String] Subscription status: active, unsubscribed, or deleted
    attr_reader :status
    # @return [Integer] Subscription timestamp (Unix epoch)
    attr_reader :subscribed_on
    # @return [String] Type of last bounce (none, soft, or hard)
    attr_reader :last_bounce_type
    # @return [Integer] Total number of bounces for this contact
    attr_reader :bounces_count
    # @return [Array<CakemailApiClient::CustomAttributesDataResponse>] Custom attribute name-value pairs
    attr_reader :custom_attributes
    # @return [Array<String>] Tags assigned to this contact
    attr_reader :tags
    # @return [Array<String>] Interests assigned to this contact
    attr_reader :interests
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Unique contact identifier
    # @param email [String] Contact email address
    # @param status [String] Subscription status: active, unsubscribed, or deleted
    # @param subscribed_on [Integer] Subscription timestamp (Unix epoch)
    # @param last_bounce_type [String] Type of last bounce (none, soft, or hard)
    # @param bounces_count [Integer] Total number of bounces for this contact
    # @param custom_attributes [Array<CakemailApiClient::CustomAttributesDataResponse>] Custom attribute name-value pairs
    # @param tags [Array<String>] Tags assigned to this contact
    # @param interests [Array<String>] Interests assigned to this contact
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ContactFullResponse]
    def initialize(id:, email:, status:, subscribed_on:, last_bounce_type:, bounces_count:, custom_attributes:,
                   tags: OMIT, interests: OMIT, additional_properties: nil)
      @id = id
      @email = email
      @status = status
      @subscribed_on = subscribed_on
      @last_bounce_type = last_bounce_type
      @bounces_count = bounces_count
      @custom_attributes = custom_attributes
      @tags = tags if tags != OMIT
      @interests = interests if interests != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "email": email,
        "status": status,
        "subscribed_on": subscribed_on,
        "last_bounce_type": last_bounce_type,
        "bounces_count": bounces_count,
        "custom_attributes": custom_attributes,
        "tags": tags,
        "interests": interests
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ContactFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ContactFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      email = struct["email"]
      status = struct["status"]
      subscribed_on = struct["subscribed_on"]
      last_bounce_type = struct["last_bounce_type"]
      bounces_count = struct["bounces_count"]
      custom_attributes = parsed_json["custom_attributes"]&.map do |v|
        v = v.to_json
        CakemailApiClient::CustomAttributesDataResponse.from_json(json_object: v)
      end
      tags = struct["tags"]
      interests = struct["interests"]
      new(
        id: id,
        email: email,
        status: status,
        subscribed_on: subscribed_on,
        last_bounce_type: last_bounce_type,
        bounces_count: bounces_count,
        custom_attributes: custom_attributes,
        tags: tags,
        interests: interests,
        additional_properties: struct
      )
    end

    # Serialize an instance of ContactFullResponse to a JSON object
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
      obj.id.is_a?(Integer) != false || raise("Passed value for field obj.id is not the expected type, validation failed.")
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.status.is_a?(String) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.subscribed_on.is_a?(Integer) != false || raise("Passed value for field obj.subscribed_on is not the expected type, validation failed.")
      obj.last_bounce_type.is_a?(String) != false || raise("Passed value for field obj.last_bounce_type is not the expected type, validation failed.")
      obj.bounces_count.is_a?(Integer) != false || raise("Passed value for field obj.bounces_count is not the expected type, validation failed.")
      obj.custom_attributes.is_a?(Array) != false || raise("Passed value for field obj.custom_attributes is not the expected type, validation failed.")
      obj.tags&.is_a?(Array) != false || raise("Passed value for field obj.tags is not the expected type, validation failed.")
      obj.interests&.is_a?(Array) != false || raise("Passed value for field obj.interests is not the expected type, validation failed.")
    end
  end
end
