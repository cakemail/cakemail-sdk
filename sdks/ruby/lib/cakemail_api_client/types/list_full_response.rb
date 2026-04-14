# frozen_string_literal: true

require_relative "list_sender_response"
require_relative "list_redirections_response"
require_relative "list_pages_response"
require_relative "list_webhook_response"
require "ostruct"
require "json"

module CakemailApiClient
  class ListFullResponse
    # @return [Integer] Unique list identifier
    attr_reader :id
    # @return [String] List name
    attr_reader :name
    # @return [String] List status: active, archived, or deleted
    attr_reader :status
    # @return [Boolean] Whether the anti-spam policy has been accepted
    attr_reader :policy_accepted
    # @return [String] Default language for the list (e.g. en_US)
    attr_reader :language
    # @return [Integer] Creation timestamp (Unix epoch)
    attr_reader :created_on
    # @return [CakemailApiClient::ListSenderResponse] Default sender identity for campaigns
    attr_reader :default_sender
    # @return [CakemailApiClient::ListRedirectionsResponse] Redirect URLs after subscription events
    attr_reader :redirections
    # @return [CakemailApiClient::ListPagesResponse] Hosted page URLs for subscription management
    attr_reader :pages
    # @return [CakemailApiClient::ListWebhookResponse] Webhook configuration for list events
    attr_reader :webhook
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param id [Integer] Unique list identifier
    # @param name [String] List name
    # @param status [String] List status: active, archived, or deleted
    # @param policy_accepted [Boolean] Whether the anti-spam policy has been accepted
    # @param language [String] Default language for the list (e.g. en_US)
    # @param created_on [Integer] Creation timestamp (Unix epoch)
    # @param default_sender [CakemailApiClient::ListSenderResponse] Default sender identity for campaigns
    # @param redirections [CakemailApiClient::ListRedirectionsResponse] Redirect URLs after subscription events
    # @param pages [CakemailApiClient::ListPagesResponse] Hosted page URLs for subscription management
    # @param webhook [CakemailApiClient::ListWebhookResponse] Webhook configuration for list events
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ListFullResponse]
    def initialize(id:, name:, status:, language:, created_on:, default_sender:, redirections:, pages:, webhook:,
                   policy_accepted: OMIT, additional_properties: nil)
      @id = id
      @name = name
      @status = status
      @policy_accepted = policy_accepted if policy_accepted != OMIT
      @language = language
      @created_on = created_on
      @default_sender = default_sender
      @redirections = redirections
      @pages = pages
      @webhook = webhook
      @additional_properties = additional_properties
      @_field_set = {
        "id": id,
        "name": name,
        "status": status,
        "policy_accepted": policy_accepted,
        "language": language,
        "created_on": created_on,
        "default_sender": default_sender,
        "redirections": redirections,
        "pages": pages,
        "webhook": webhook
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of ListFullResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ListFullResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      id = struct["id"]
      name = struct["name"]
      status = struct["status"]
      policy_accepted = struct["policy_accepted"]
      language = struct["language"]
      created_on = struct["created_on"]
      if parsed_json["default_sender"].nil?
        default_sender = nil
      else
        default_sender = parsed_json["default_sender"].to_json
        default_sender = CakemailApiClient::ListSenderResponse.from_json(json_object: default_sender)
      end
      if parsed_json["redirections"].nil?
        redirections = nil
      else
        redirections = parsed_json["redirections"].to_json
        redirections = CakemailApiClient::ListRedirectionsResponse.from_json(json_object: redirections)
      end
      if parsed_json["pages"].nil?
        pages = nil
      else
        pages = parsed_json["pages"].to_json
        pages = CakemailApiClient::ListPagesResponse.from_json(json_object: pages)
      end
      if parsed_json["webhook"].nil?
        webhook = nil
      else
        webhook = parsed_json["webhook"].to_json
        webhook = CakemailApiClient::ListWebhookResponse.from_json(json_object: webhook)
      end
      new(
        id: id,
        name: name,
        status: status,
        policy_accepted: policy_accepted,
        language: language,
        created_on: created_on,
        default_sender: default_sender,
        redirections: redirections,
        pages: pages,
        webhook: webhook,
        additional_properties: struct
      )
    end

    # Serialize an instance of ListFullResponse to a JSON object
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
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.status.is_a?(String) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      obj.policy_accepted&.is_a?(Boolean) != false || raise("Passed value for field obj.policy_accepted is not the expected type, validation failed.")
      obj.language.is_a?(String) != false || raise("Passed value for field obj.language is not the expected type, validation failed.")
      obj.created_on.is_a?(Integer) != false || raise("Passed value for field obj.created_on is not the expected type, validation failed.")
      CakemailApiClient::ListSenderResponse.validate_raw(obj: obj.default_sender)
      CakemailApiClient::ListRedirectionsResponse.validate_raw(obj: obj.redirections)
      CakemailApiClient::ListPagesResponse.validate_raw(obj: obj.pages)
      CakemailApiClient::ListWebhookResponse.validate_raw(obj: obj.webhook)
    end
  end
end
