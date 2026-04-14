# frozen_string_literal: true

require_relative "mfa_type"
require "ostruct"
require "json"

module CakemailApiClient
  class NewTotpmfaResponse
    # @return [String] MFA method id
    attr_reader :id
    # @return [CakemailApiClient::MFA_TYPE] MFA type
    attr_reader :type
    # @return [String] MFA method description
    attr_reader :description
    # @return [String] A base64 encoded inline image of a QR code
    attr_reader :qr_code
    # @return [String] A secret key
    attr_reader :secret
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] MFA method id
    # @param type [CakemailApiClient::MFA_TYPE] MFA type
    # @param description [String] MFA method description
    # @param qr_code [String] A base64 encoded inline image of a QR code
    # @param secret [String] A secret key
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::NewTotpmfaResponse]
    def initialize(id:, qr_code:, secret:, type: OMIT, description: OMIT, additional_properties: nil)
      @id = id
      @type = type if type != OMIT
      @description = description if description != OMIT
      @qr_code = qr_code
      @secret = secret
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "type": type,
        "description": description,
        "qr_code": qr_code,
        "secret": secret
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of NewTotpmfaResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::NewTotpmfaResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      type = struct["type"]
      description = struct["description"]
      qr_code = struct["qr_code"]
      secret = struct["secret"]
      new(
        id: id,
        type: type,
        description: description,
        qr_code: qr_code,
        secret: secret,
        additional_properties: struct
      )
    end

    # Serialize an instance of NewTotpmfaResponse to a JSON object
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
      obj.type&.is_a?(String) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
      obj.description&.is_a?(String) != false || raise("Passed value for field obj.description is not the expected type, validation failed.")
      obj.qr_code.is_a?(String) != false || raise("Passed value for field obj.qr_code is not the expected type, validation failed.")
      obj.secret.is_a?(String) != false || raise("Passed value for field obj.secret is not the expected type, validation failed.")
    end
  end
end
