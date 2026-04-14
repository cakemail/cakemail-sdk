# frozen_string_literal: true

require_relative "account_status"
require_relative "account_owner_response"
require_relative "usage_limits_response"
require "ostruct"
require "json"

module CakemailApiClient
  class AccountSummaryResponse
    # @return [String] Unique account identifier
    attr_reader :id
    # @return [String] Hierarchical path showing account parentage
    attr_reader :lineage
    # @return [CakemailApiClient::AccountStatus] Account status
    attr_reader :status
    # @return [Boolean] Whether this account has partner privileges
    attr_reader :partner
    # @return [String] Account display name
    attr_reader :name
    # @return [CakemailApiClient::AccountOwnerResponse] Owner user of this account
    attr_reader :account_owner
    # @return [CakemailApiClient::UsageLimitsResponse] Plan limits and feature flags
    attr_reader :usage_limits
    # @return [Integer] Account creation timestamp (Unix epoch)
    attr_reader :created_on
    # @return [String] Stripe customer ID for billing
    attr_reader :stripe_customer_id
    # @return [Integer] Account expiration timestamp (Unix epoch)
    attr_reader :expires_on
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique account identifier
    # @param lineage [String] Hierarchical path showing account parentage
    # @param status [CakemailApiClient::AccountStatus] Account status
    # @param partner [Boolean] Whether this account has partner privileges
    # @param name [String] Account display name
    # @param account_owner [CakemailApiClient::AccountOwnerResponse] Owner user of this account
    # @param usage_limits [CakemailApiClient::UsageLimitsResponse] Plan limits and feature flags
    # @param created_on [Integer] Account creation timestamp (Unix epoch)
    # @param stripe_customer_id [String] Stripe customer ID for billing
    # @param expires_on [Integer] Account expiration timestamp (Unix epoch)
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AccountSummaryResponse]
    def initialize(id:, lineage:, status:, partner:, account_owner:, usage_limits:, created_on:, name: OMIT,
                   stripe_customer_id: OMIT, expires_on: OMIT, additional_properties: nil)
      @id = id
      @lineage = lineage
      @status = status
      @partner = partner
      @name = name if name != OMIT
      @account_owner = account_owner
      @usage_limits = usage_limits
      @created_on = created_on
      @stripe_customer_id = stripe_customer_id if stripe_customer_id != OMIT
      @expires_on = expires_on if expires_on != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "lineage": lineage,
        "status": status,
        "partner": partner,
        "name": name,
        "account_owner": account_owner,
        "usage_limits": usage_limits,
        "created_on": created_on,
        "stripe_customer_id": stripe_customer_id,
        "expires_on": expires_on
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of AccountSummaryResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AccountSummaryResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      lineage = struct["lineage"]
      status = struct["status"]
      partner = struct["partner"]
      name = struct["name"]
      if parsed_json["account_owner"].nil?
        account_owner = nil
      else
        account_owner = parsed_json["account_owner"].to_json
        account_owner = CakemailApiClient::AccountOwnerResponse.from_json(json_object: account_owner)
      end
      if parsed_json["usage_limits"].nil?
        usage_limits = nil
      else
        usage_limits = parsed_json["usage_limits"].to_json
        usage_limits = CakemailApiClient::UsageLimitsResponse.from_json(json_object: usage_limits)
      end
      created_on = struct["created_on"]
      stripe_customer_id = struct["stripe_customer_id"]
      expires_on = struct["expires_on"]
      new(
        id: id,
        lineage: lineage,
        status: status,
        partner: partner,
        name: name,
        account_owner: account_owner,
        usage_limits: usage_limits,
        created_on: created_on,
        stripe_customer_id: stripe_customer_id,
        expires_on: expires_on,
        additional_properties: struct
      )
    end

    # Serialize an instance of AccountSummaryResponse to a JSON object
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
      obj.lineage.is_a?(String) != false || raise("Passed value for field obj.lineage is not the expected type, validation failed.")
      obj.status.is_a?(CakemailApiClient::AccountStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.partner.is_a?(Boolean) != false || raise("Passed value for field obj.partner is not the expected type, validation failed.")
      obj.name&.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      CakemailApiClient::AccountOwnerResponse.validate_raw(obj: obj.account_owner)
      CakemailApiClient::UsageLimitsResponse.validate_raw(obj: obj.usage_limits)
      obj.created_on.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.stripe_customer_id&.is_a?(String) != false || raise("Passed value for field obj.stripe_customer_id is not the expected type, validation failed.")
      obj.expires_on&.is_a?(Integer) != false || raise("Passed value for field obj.expires_on is not the expected type, validation failed.")
    end
  end
end
