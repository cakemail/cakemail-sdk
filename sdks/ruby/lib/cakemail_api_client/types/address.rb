# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class Address
    # @return [String] Primary street address
    attr_reader :address_1
    # @return [String] Secondary address line (suite, unit, etc.)
    attr_reader :address_2
    # @return [String] City name
    attr_reader :city
    # @return [String] Country name or code
    attr_reader :country
    # @return [String] Province, state, or region
    attr_reader :province
    # @return [String] Postal or ZIP code
    attr_reader :postal_code
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param address_1 [String] Primary street address
    # @param address_2 [String] Secondary address line (suite, unit, etc.)
    # @param city [String] City name
    # @param country [String] Country name or code
    # @param province [String] Province, state, or region
    # @param postal_code [String] Postal or ZIP code
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::Address]
    def initialize(address_1:, country:, address_2: OMIT, city: OMIT, province: OMIT, postal_code: OMIT,
                   additional_properties: nil)
      @address_1 = address_1
      @address_2 = address_2 if address_2 != OMIT
      @city = city if city != OMIT
      @country = country
      @province = province if province != OMIT
      @postal_code = postal_code if postal_code != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "address1": address_1,
        "address2": address_2,
        "city": city,
        "country": country,
        "province": province,
        "postal_code": postal_code
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of Address
    #
    # @param json_object [String]
    # @return [CakemailApiClient::Address]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      address_1 = struct["address1"]
      address_2 = struct["address2"]
      city = struct["city"]
      country = struct["country"]
      province = struct["province"]
      postal_code = struct["postal_code"]
      new(
        address_1: address_1,
        address_2: address_2,
        city: city,
        country: country,
        province: province,
        postal_code: postal_code,
        additional_properties: struct
      )
    end

    # Serialize an instance of Address to a JSON object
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
      obj.address_1.is_a?(String) != false || raise("Passed value for field obj.address_1 is not the expected type, validation failed.")
      obj.address_2&.is_a?(String) != false || raise("Passed value for field obj.address_2 is not the expected type, validation failed.")
      obj.city&.is_a?(String) != false || raise("Passed value for field obj.city is not the expected type, validation failed.")
      obj.country.is_a?(String) != false || raise("Passed value for field obj.country is not the expected type, validation failed.")
      obj.province&.is_a?(String) != false || raise("Passed value for field obj.province is not the expected type, validation failed.")
      obj.postal_code&.is_a?(String) != false || raise("Passed value for field obj.postal_code is not the expected type, validation failed.")
    end
  end
end
