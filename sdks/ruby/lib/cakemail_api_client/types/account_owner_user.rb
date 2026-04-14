# frozen_string_literal: true

require_relative "languages"
require_relative "password_strength_requirement"
require "ostruct"
require "json"

module CakemailApiClient
  class AccountOwnerUser
    # @return [String] First name
    attr_reader :first_name
    # @return [String] Last name
    attr_reader :last_name
    # @return [String] Job title
    attr_reader :title
    # @return [String] Office phone number
    attr_reader :office_phone
    # @return [String] Mobile phone number (digits only)
    attr_reader :mobile_phone
    # @return [CakemailApiClient::Languages] Preferred language (e.g. en_US, fr_FR)
    attr_reader :language
    # @return [String] IANA timezone identifier (e.g. America/Montreal)
    attr_reader :timezone
    # @return [String]
    attr_reader :password
    # @return [String] Email address, used as the login username
    attr_reader :email
    # @return [CakemailApiClient::PasswordStrengthRequirement] Minimum entropy requirement for the password
    attr_reader :password_strength_requirement
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param first_name [String] First name
    # @param last_name [String] Last name
    # @param title [String] Job title
    # @param office_phone [String] Office phone number
    # @param mobile_phone [String] Mobile phone number (digits only)
    # @param language [CakemailApiClient::Languages] Preferred language (e.g. en_US, fr_FR)
    # @param timezone [String] IANA timezone identifier (e.g. America/Montreal)
    # @param password [String]
    # @param email [String] Email address, used as the login username
    # @param password_strength_requirement [CakemailApiClient::PasswordStrengthRequirement] Minimum entropy requirement for the password
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AccountOwnerUser]
    def initialize(first_name:, last_name:, email:, title: OMIT, office_phone: OMIT, mobile_phone: OMIT, language: OMIT,
                   timezone: OMIT, password: OMIT, password_strength_requirement: OMIT, additional_properties: nil)
      @first_name = first_name
      @last_name = last_name
      @title = title if title != OMIT
      @office_phone = office_phone if office_phone != OMIT
      @mobile_phone = mobile_phone if mobile_phone != OMIT
      @language = language if language != OMIT
      @timezone = timezone if timezone != OMIT
      @password = password if password != OMIT
      @email = email
      @password_strength_requirement = password_strength_requirement if password_strength_requirement != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "first_name": first_name,
        "last_name": last_name,
        "title": title,
        "office_phone": office_phone,
        "mobile_phone": mobile_phone,
        "language": language,
        "timezone": timezone,
        "password": password,
        "email": email,
        "password_strength_requirement": password_strength_requirement
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of AccountOwnerUser
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AccountOwnerUser]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      first_name = struct["first_name"]
      last_name = struct["last_name"]
      title = struct["title"]
      office_phone = struct["office_phone"]
      mobile_phone = struct["mobile_phone"]
      language = struct["language"]
      timezone = struct["timezone"]
      password = struct["password"]
      email = struct["email"]
      password_strength_requirement = struct["password_strength_requirement"]
      new(
        first_name: first_name,
        last_name: last_name,
        title: title,
        office_phone: office_phone,
        mobile_phone: mobile_phone,
        language: language,
        timezone: timezone,
        password: password,
        email: email,
        password_strength_requirement: password_strength_requirement,
        additional_properties: struct
      )
    end

    # Serialize an instance of AccountOwnerUser to a JSON object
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
      obj.first_name.is_a?(String) != false || raise("Passed value for field obj.first_name is not the expected type, validation failed.")
      obj.last_name.is_a?(String) != false || raise("Passed value for field obj.last_name is not the expected type, validation failed.")
      obj.title&.is_a?(String) != false || raise("Passed value for field obj.title is not the expected type, validation failed.")
      obj.office_phone&.is_a?(String) != false || raise("Passed value for field obj.office_phone is not the expected type, validation failed.")
      obj.mobile_phone&.is_a?(String) != false || raise("Passed value for field obj.mobile_phone is not the expected type, validation failed.")
      obj.language&.is_a?(CakemailApiClient::Languages) != false || raise("Passed value for field obj.language is not the expected type, validation failed.")
      obj.timezone&.is_a?(String) != false || raise("Passed value for field obj.timezone is not the expected type, validation failed.")
      obj.password&.is_a?(String) != false || raise("Passed value for field obj.password is not the expected type, validation failed.")
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.password_strength_requirement&.is_a?(CakemailApiClient::PasswordStrengthRequirement) != false || raise("Passed value for field obj.password_strength_requirement is not the expected type, validation failed.")
    end
  end
end
