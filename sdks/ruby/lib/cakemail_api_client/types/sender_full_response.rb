# frozen_string_literal: true

require_relative "languages"
require "ostruct"
require "json"

module CakemailApiClient
  class SenderFullResponse
    # @return [String] Unique identifier for the sender
    attr_reader :id
    # @return [String] Display name of the sender
    attr_reader :name
    # @return [String] Email address of the sender
    attr_reader :email
    # @return [Boolean] Whether the sender email is confirmed
    attr_reader :confirmed
    # @return [Integer] Timestamp when the sender was confirmed
    attr_reader :confirmed_on
    # @return [CakemailApiClient::Languages] Language for confirmation emails
    attr_reader :language
    # @return [Integer] Timestamp of the last confirmation email sent
    attr_reader :last_confirmation_sent_on
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique identifier for the sender
    # @param name [String] Display name of the sender
    # @param email [String] Email address of the sender
    # @param confirmed [Boolean] Whether the sender email is confirmed
    # @param confirmed_on [Integer] Timestamp when the sender was confirmed
    # @param language [CakemailApiClient::Languages] Language for confirmation emails
    # @param last_confirmation_sent_on [Integer] Timestamp of the last confirmation email sent
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SenderFullResponse]
    def initialize(id:, name:, email:, confirmed:, confirmed_on: OMIT, language: OMIT, last_confirmation_sent_on: OMIT,
                   additional_properties: nil)
      @id = id
      @name = name
      @email = email
      @confirmed = confirmed
      @confirmed_on = confirmed_on if confirmed_on != OMIT
      @language = language if language != OMIT
      @last_confirmation_sent_on = last_confirmation_sent_on if last_confirmation_sent_on != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "email": email,
        "confirmed": confirmed,
        "confirmed_on": confirmed_on,
        "language": language,
        "last_confirmation_sent_on": last_confirmation_sent_on
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SenderFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SenderFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      name = struct["name"]
      email = struct["email"]
      confirmed = struct["confirmed"]
      confirmed_on = struct["confirmed_on"]
      language = struct["language"]
      last_confirmation_sent_on = struct["last_confirmation_sent_on"]
      new(
        id: id,
        name: name,
        email: email,
        confirmed: confirmed,
        confirmed_on: confirmed_on,
        language: language,
        last_confirmation_sent_on: last_confirmation_sent_on,
        additional_properties: struct
      )
    end

    # Serialize an instance of SenderFullResponse to a JSON object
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
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.email.is_a?(String) != false || raise("Passed value for field obj.email is not the expected type, validation failed.")
      obj.confirmed.is_a?(Boolean) != false || raise("Passed value for field obj.confirmed is not the expected type, validation failed.")
      obj.confirmed_on&.is_a?(Integer) != false || raise("Passed value for field obj.confirmed_on is not the expected type, validation failed.")
      obj.language&.is_a?(CakemailApiClient::Languages) != false || raise("Passed value for field obj.language is not the expected type, validation failed.")
      obj.last_confirmation_sent_on&.is_a?(Integer) != false || raise("Passed value for field obj.last_confirmation_sent_on is not the expected type, validation failed.")
    end
  end
end
