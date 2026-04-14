# frozen_string_literal: true

require_relative "languages"
require "ostruct"
require "json"

module CakemailApiClient
  class UserFullResponse
    # @return [String] Unique user identifier
    attr_reader :id
    # @return [String] User email address, used as the login username
    attr_reader :email
    # @return [String] User status: active, suspended, or pending
    attr_reader :status
    # @return [Integer] Account creation timestamp (Unix epoch)
    attr_reader :created_on
    # @return [Integer] Last login or activity timestamp (Unix epoch)
    attr_reader :last_activity_on
    # @return [Integer] Expiration timestamp for pending users (Unix epoch)
    attr_reader :expires_on
    # @return [String] First name
    attr_reader :first_name
    # @return [String] Last name
    attr_reader :last_name
    # @return [String] Job title
    attr_reader :title
    # @return [CakemailApiClient::Languages] Preferred language (e.g. en_US, fr_FR)
    attr_reader :language
    # @return [String] IANA timezone (e.g. America/Montreal)
    attr_reader :timezone
    # @return [String] Office phone number
    attr_reader :office_phone
    # @return [String] Mobile phone number
    attr_reader :mobile_phone
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique user identifier
    # @param email [String] User email address, used as the login username
    # @param status [String] User status: active, suspended, or pending
    # @param created_on [Integer] Account creation timestamp (Unix epoch)
    # @param last_activity_on [Integer] Last login or activity timestamp (Unix epoch)
    # @param expires_on [Integer] Expiration timestamp for pending users (Unix epoch)
    # @param first_name [String] First name
    # @param last_name [String] Last name
    # @param title [String] Job title
    # @param language [CakemailApiClient::Languages] Preferred language (e.g. en_US, fr_FR)
    # @param timezone [String] IANA timezone (e.g. America/Montreal)
    # @param office_phone [String] Office phone number
    # @param mobile_phone [String] Mobile phone number
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UserFullResponse]
    def initialize(id:, email:, status:, created_on: OMIT, last_activity_on: OMIT, expires_on: OMIT, first_name: OMIT,
                   last_name: OMIT, title: OMIT, language: OMIT, timezone: OMIT, office_phone: OMIT, mobile_phone: OMIT, additional_properties: nil)
      @id = id
      @email = email
      @status = status
      @created_on = created_on if created_on != OMIT
      @last_activity_on = last_activity_on if last_activity_on != OMIT
      @expires_on = expires_on if expires_on != OMIT
      @first_name = first_name if first_name != OMIT
      @last_name = last_name if last_name != OMIT
      @title = title if title != OMIT
      @language = language if language != OMIT
      @timezone = timezone if timezone != OMIT
      @office_phone = office_phone if office_phone != OMIT
      @mobile_phone = mobile_phone if mobile_phone != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "email": email,
        "status": status,
        "created_on": created_on,
        "last_activity_on": last_activity_on,
        "expires_on": expires_on,
        "first_name": first_name,
        "last_name": last_name,
        "title": title,
        "language": language,
        "timezone": timezone,
        "office_phone": office_phone,
        "mobile_phone": mobile_phone
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UserFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UserFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      email = struct["email"]
      status = struct["status"]
      created_on = struct["created_on"]
      last_activity_on = struct["last_activity_on"]
      expires_on = struct["expires_on"]
      first_name = struct["first_name"]
      last_name = struct["last_name"]
      title = struct["title"]
      language = struct["language"]
      timezone = struct["timezone"]
      office_phone = struct["office_phone"]
      mobile_phone = struct["mobile_phone"]
      new(
        id: id,
        email: email,
        status: status,
        created_on: created_on,
        last_activity_on: last_activity_on,
        expires_on: expires_on,
        first_name: first_name,
        last_name: last_name,
        title: title,
        language: language,
        timezone: timezone,
        office_phone: office_phone,
        mobile_phone: mobile_phone,
        additional_properties: struct
      )
    end

    # Serialize an instance of UserFullResponse to a JSON object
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
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.status.is_a?(String) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.created_on&.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.last_activity_on&.is_a?(Integer) != false || raise("Passed value for field obj.last_activity_on is not the expected type, validation failed.")
      obj.expires_on&.is_a?(Integer) != false || raise("Passed value for field obj.expires_on is not the expected type, validation failed.")
      obj.first_name&.is_a?(String) != false || raise("Passed value for field obj.first_name is not the expected type, validation failed.")
      obj.last_name&.is_a?(String) != false || raise("Passed value for field obj.last_name is not the expected type, validation failed.")
      obj.title&.is_a?(String) != false || raise("Passed value for field obj.title is not the expected type, validation failed.")
      obj.language&.is_a?(CakemailApiClient::Languages) != false || raise("Passed value for field obj.language is not the expected type, validation failed.")
      obj.timezone&.is_a?(String) != false || raise("Passed value for field obj.timezone is not the expected type, validation failed.")
      obj.office_phone&.is_a?(String) != false || raise("Passed value for field obj.office_phone is not the expected type, validation failed.")
      obj.mobile_phone&.is_a?(String) != false || raise("Passed value for field obj.mobile_phone is not the expected type, validation failed.")
    end
  end
end
