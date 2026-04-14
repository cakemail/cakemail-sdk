# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class DkimKeyFullResponse
    # @return [Integer] Unique identifier for the DKIM key
    attr_reader :id
    # @return [String] Current status of the DKIM key
    attr_reader :status
    # @return [String] DNS selector for the DKIM key
    attr_reader :selector
    # @return [String] Domain associated with the DKIM key
    attr_reader :domain
    # @return [String] Public key value for DNS record
    attr_reader :public_key
    # @return [Boolean] Whether this is the account default DKIM key
    attr_reader :account_default
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Unique identifier for the DKIM key
    # @param status [String] Current status of the DKIM key
    # @param selector [String] DNS selector for the DKIM key
    # @param domain [String] Domain associated with the DKIM key
    # @param public_key [String] Public key value for DNS record
    # @param account_default [Boolean] Whether this is the account default DKIM key
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::DkimKeyFullResponse]
    def initialize(id:, selector:, domain:, public_key:, account_default:, status: OMIT, additional_properties: nil)
      @id = id
      @status = status if status != OMIT
      @selector = selector
      @domain = domain
      @public_key = public_key
      @account_default = account_default
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "status": status,
        "selector": selector,
        "domain": domain,
        "public_key": public_key,
        "account_default": account_default
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of DkimKeyFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::DkimKeyFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      id = struct["id"]
      status = struct["status"]
      selector = struct["selector"]
      domain = struct["domain"]
      public_key = struct["public_key"]
      account_default = struct["account_default"]
      new(
        id: id,
        status: status,
        selector: selector,
        domain: domain,
        public_key: public_key,
        account_default: account_default,
        additional_properties: struct
      )
    end

    # Serialize an instance of DkimKeyFullResponse to a JSON object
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
      obj.status&.is_a?(String) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.selector.is_a?(String) != false || raise("Passed value for field obj.selector is not the expected type, validation failed.")
      obj.domain.is_a?(String) != false || raise("Passed value for field obj.domain is not the expected type, validation failed.")
      obj.public_key.is_a?(String) != false || raise("Passed value for field obj.public_key is not the expected type, validation failed.")
      obj.account_default.is_a?(Boolean) != false || raise("Passed value for field obj.account_default is not the expected type, validation failed.")
    end
  end
end
