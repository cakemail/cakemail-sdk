# frozen_string_literal: true

require_relative "system_email_template"
require "ostruct"
require "json"

module CakemailApiClient
  class SystemEmailsTemplates
    # @return [Array<CakemailApiClient::SystemEmailTemplate>]
    attr_reader :account_confirm
    # @return [Array<CakemailApiClient::SystemEmailTemplate>]
    attr_reader :user_confirm
    # @return [Array<CakemailApiClient::SystemEmailTemplate>]
    attr_reader :sender_confirm
    # @return [Array<CakemailApiClient::SystemEmailTemplate>]
    attr_reader :password_reset
    # @return [Array<CakemailApiClient::SystemEmailTemplate>]
    attr_reader :contact_double_opt_in
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param account_confirm [Array<CakemailApiClient::SystemEmailTemplate>]
    # @param user_confirm [Array<CakemailApiClient::SystemEmailTemplate>]
    # @param sender_confirm [Array<CakemailApiClient::SystemEmailTemplate>]
    # @param password_reset [Array<CakemailApiClient::SystemEmailTemplate>]
    # @param contact_double_opt_in [Array<CakemailApiClient::SystemEmailTemplate>]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SystemEmailsTemplates]
    def initialize(account_confirm: OMIT, user_confirm: OMIT, sender_confirm: OMIT, password_reset: OMIT,
                   contact_double_opt_in: OMIT, additional_properties: nil)
      @account_confirm = account_confirm if account_confirm != OMIT
      @user_confirm = user_confirm if user_confirm != OMIT
      @sender_confirm = sender_confirm if sender_confirm != OMIT
      @password_reset = password_reset if password_reset != OMIT
      @contact_double_opt_in = contact_double_opt_in if contact_double_opt_in != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "account_confirm": account_confirm,
        "user_confirm": user_confirm,
        "sender_confirm": sender_confirm,
        "password_reset": password_reset,
        "contact_double_opt_in": contact_double_opt_in
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SystemEmailsTemplates
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SystemEmailsTemplates]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      account_confirm = parsed_json["account_confirm"]&.map do |v|
        v = v.to_json
        CakemailApiClient::SystemEmailTemplate.from_json(json_object: v)
      end
      user_confirm = parsed_json["user_confirm"]&.map do |v|
        v = v.to_json
        CakemailApiClient::SystemEmailTemplate.from_json(json_object: v)
      end
      sender_confirm = parsed_json["sender_confirm"]&.map do |v|
        v = v.to_json
        CakemailApiClient::SystemEmailTemplate.from_json(json_object: v)
      end
      password_reset = parsed_json["password_reset"]&.map do |v|
        v = v.to_json
        CakemailApiClient::SystemEmailTemplate.from_json(json_object: v)
      end
      contact_double_opt_in = parsed_json["contact_double_opt_in"]&.map do |v|
        v = v.to_json
        CakemailApiClient::SystemEmailTemplate.from_json(json_object: v)
      end
      new(
        account_confirm: account_confirm,
        user_confirm: user_confirm,
        sender_confirm: sender_confirm,
        password_reset: password_reset,
        contact_double_opt_in: contact_double_opt_in,
        additional_properties: struct
      )
    end

    # Serialize an instance of SystemEmailsTemplates to a JSON object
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
      obj.account_confirm&.is_a?(Array) != false || raise("Passed value for field obj.account_confirm is not the expected type, validation failed.")
      obj.user_confirm&.is_a?(Array) != false || raise("Passed value for field obj.user_confirm is not the expected type, validation failed.")
      obj.sender_confirm&.is_a?(Array) != false || raise("Passed value for field obj.sender_confirm is not the expected type, validation failed.")
      obj.password_reset&.is_a?(Array) != false || raise("Passed value for field obj.password_reset is not the expected type, validation failed.")
      obj.contact_double_opt_in&.is_a?(Array) != false || raise("Passed value for field obj.contact_double_opt_in is not the expected type, validation failed.")
    end
  end
end
