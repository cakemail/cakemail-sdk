# frozen_string_literal: true

require_relative "account_status"
require_relative "address_response"
require_relative "account_owner_response"
require_relative "usage_limits_response"
require_relative "account_overrides"
require "ostruct"
require "json"

module CakemailApiClient
  class AccountFullResponse
    # @return [String] Unique account identifier
    attr_reader :id
    # @return [String] Hierarchical path showing account parentage (e.g. "1-2-3")
    attr_reader :lineage
    # @return [CakemailApiClient::AccountStatus] Account status
    attr_reader :status
    # @return [String] Account display name
    attr_reader :name
    # @return [CakemailApiClient::AddressResponse] Mailing address (required for CAN-SPAM compliance)
    attr_reader :address
    # @return [CakemailApiClient::AccountOwnerResponse] Owner user of this account
    attr_reader :account_owner
    # @return [String] Fax number
    attr_reader :fax
    # @return [String] Phone number
    attr_reader :phone
    # @return [String] Website URL
    attr_reader :website
    # @return [String] Account logo URL
    attr_reader :logo
    # @return [CakemailApiClient::UsageLimitsResponse] Plan limits and feature flags
    attr_reader :usage_limits
    # @return [Integer] Last activity timestamp (Unix epoch)
    attr_reader :last_activity_on
    # @return [Integer] Account creation timestamp (Unix epoch)
    attr_reader :created_on
    # @return [Boolean] Whether this account has partner privileges
    attr_reader :partner
    # @return [Boolean] Whether this account has been converted to an organization
    attr_reader :organization
    # @return [String] Stripe customer ID for billing
    attr_reader :stripe_customer_id
    # @return [CakemailApiClient::AccountOverrides] Account-level feature overrides
    attr_reader :overrides
    # @return [Hash{String => Object}] Custom key-value metadata
    attr_reader :metadata
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [String] Unique account identifier
    # @param lineage [String] Hierarchical path showing account parentage (e.g. "1-2-3")
    # @param status [CakemailApiClient::AccountStatus] Account status
    # @param name [String] Account display name
    # @param address [CakemailApiClient::AddressResponse] Mailing address (required for CAN-SPAM compliance)
    # @param account_owner [CakemailApiClient::AccountOwnerResponse] Owner user of this account
    # @param fax [String] Fax number
    # @param phone [String] Phone number
    # @param website [String] Website URL
    # @param logo [String] Account logo URL
    # @param usage_limits [CakemailApiClient::UsageLimitsResponse] Plan limits and feature flags
    # @param last_activity_on [Integer] Last activity timestamp (Unix epoch)
    # @param created_on [Integer] Account creation timestamp (Unix epoch)
    # @param partner [Boolean] Whether this account has partner privileges
    # @param organization [Boolean] Whether this account has been converted to an organization
    # @param stripe_customer_id [String] Stripe customer ID for billing
    # @param overrides [CakemailApiClient::AccountOverrides] Account-level feature overrides
    # @param metadata [Hash{String => Object}] Custom key-value metadata
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::AccountFullResponse]
    def initialize(id:, lineage:, status:, address:, account_owner:, logo:, usage_limits:, last_activity_on:,
                   created_on:, partner:, organization:, overrides:, name: OMIT, fax: OMIT, phone: OMIT, website: OMIT, stripe_customer_id: OMIT, metadata: OMIT, additional_properties: nil)
      @id = id
      @lineage = lineage
      @status = status
      @name = name if name != OMIT
      @address = address
      @account_owner = account_owner
      @fax = fax if fax != OMIT
      @phone = phone if phone != OMIT
      @website = website if website != OMIT
      @logo = logo
      @usage_limits = usage_limits
      @last_activity_on = last_activity_on
      @created_on = created_on
      @partner = partner
      @organization = organization
      @stripe_customer_id = stripe_customer_id if stripe_customer_id != OMIT
      @overrides = overrides
      @metadata = metadata if metadata != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "lineage": lineage,
        "status": status,
        "name": name,
        "address": address,
        "account_owner": account_owner,
        "fax": fax,
        "phone": phone,
        "website": website,
        "logo": logo,
        "usage_limits": usage_limits,
        "last_activity_on": last_activity_on,
        "created_on": created_on,
        "partner": partner,
        "organization": organization,
        "stripe_customer_id": stripe_customer_id,
        "overrides": overrides,
        "metadata": metadata
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of AccountFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::AccountFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      lineage = struct["lineage"]
      status = struct["status"]
      name = struct["name"]
      if parsed_json["address"].nil?
        address = nil
      else
        address = parsed_json["address"].to_json
        address = CakemailApiClient::AddressResponse.from_json(json_object: address)
      end
      if parsed_json["account_owner"].nil?
        account_owner = nil
      else
        account_owner = parsed_json["account_owner"].to_json
        account_owner = CakemailApiClient::AccountOwnerResponse.from_json(json_object: account_owner)
      end
      fax = struct["fax"]
      phone = struct["phone"]
      website = struct["website"]
      logo = struct["logo"]
      if parsed_json["usage_limits"].nil?
        usage_limits = nil
      else
        usage_limits = parsed_json["usage_limits"].to_json
        usage_limits = CakemailApiClient::UsageLimitsResponse.from_json(json_object: usage_limits)
      end
      last_activity_on = struct["last_activity_on"]
      created_on = struct["created_on"]
      partner = struct["partner"]
      organization = struct["organization"]
      stripe_customer_id = struct["stripe_customer_id"]
      if parsed_json["overrides"].nil?
        overrides = nil
      else
        overrides = parsed_json["overrides"].to_json
        overrides = CakemailApiClient::AccountOverrides.from_json(json_object: overrides)
      end
      metadata = struct["metadata"]
      new(
        id: id,
        lineage: lineage,
        status: status,
        name: name,
        address: address,
        account_owner: account_owner,
        fax: fax,
        phone: phone,
        website: website,
        logo: logo,
        usage_limits: usage_limits,
        last_activity_on: last_activity_on,
        created_on: created_on,
        partner: partner,
        organization: organization,
        stripe_customer_id: stripe_customer_id,
        overrides: overrides,
        metadata: metadata,
        additional_properties: struct
      )
    end

    # Serialize an instance of AccountFullResponse to a JSON object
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
      obj.name&.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      CakemailApiClient::AddressResponse.validate_raw(obj: obj.address)
      CakemailApiClient::AccountOwnerResponse.validate_raw(obj: obj.account_owner)
      obj.fax&.is_a?(String) != false || raise("Passed value for field obj.fax is not the expected type, validation failed.")
      obj.phone&.is_a?(String) != false || raise("Passed value for field obj.phone is not the expected type, validation failed.")
      obj.website&.is_a?(String) != false || raise("Passed value for field obj.website is not the expected type, validation failed.")
      obj.logo.is_a?(String) != false || raise("Passed value for field obj.logo is not the expected type, validation failed.")
      CakemailApiClient::UsageLimitsResponse.validate_raw(obj: obj.usage_limits)
      obj.last_activity_on.is_a?(Integer) != false || raise("Passed value for field obj.last_activity_on is not the expected type, validation failed.")
      obj.created_on.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      obj.partner.is_a?(Boolean) != false || raise("Passed value for field obj.partner is not the expected type, validation failed.")
      obj.organization.is_a?(Boolean) != false || raise("Passed value for field obj.organization is not the expected type, validation failed.")
      obj.stripe_customer_id&.is_a?(String) != false || raise("Passed value for field obj.stripe_customer_id is not the expected type, validation failed.")
      CakemailApiClient::AccountOverrides.validate_raw(obj: obj.overrides)
      obj.metadata&.is_a?(Hash) != false || raise("Passed value for field obj.metadata is not the expected type, validation failed.")
    end
  end
end
