# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class ActionStatResponse
    # @return [Integer]
    attr_reader :bounces
    # @return [Integer]
    attr_reader :bounces_address_changed
    # @return [Integer]
    attr_reader :bounces_challenge_response
    # @return [Integer]
    attr_reader :bounces_dns_failure
    # @return [Integer]
    attr_reader :bounces_full_mailbox
    # @return [Integer]
    attr_reader :bounces_hard
    # @return [Integer]
    attr_reader :bounces_mail_blocked
    # @return [Integer]
    attr_reader :bounces_soft
    # @return [Integer]
    attr_reader :bounces_transient
    # @return [Integer]
    attr_reader :unique_clicks
    # @return [Integer]
    attr_reader :forwards
    # @return [Integer]
    attr_reader :implied_opens
    # @return [Integer]
    attr_reader :unique_opens
    # @return [Integer]
    attr_reader :unopens
    # @return [Integer]
    attr_reader :clicks
    # @return [Integer]
    attr_reader :opens
    # @return [Integer]
    attr_reader :spams
    # @return [Float]
    attr_reader :spam_rate
    # @return [Integer]
    attr_reader :unsubscribes
    # @return [Integer]
    attr_reader :sent_emails
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param bounces [Integer]
    # @param bounces_address_changed [Integer]
    # @param bounces_challenge_response [Integer]
    # @param bounces_dns_failure [Integer]
    # @param bounces_full_mailbox [Integer]
    # @param bounces_hard [Integer]
    # @param bounces_mail_blocked [Integer]
    # @param bounces_soft [Integer]
    # @param bounces_transient [Integer]
    # @param unique_clicks [Integer]
    # @param forwards [Integer]
    # @param implied_opens [Integer]
    # @param unique_opens [Integer]
    # @param unopens [Integer]
    # @param clicks [Integer]
    # @param opens [Integer]
    # @param spams [Integer]
    # @param spam_rate [Float]
    # @param unsubscribes [Integer]
    # @param sent_emails [Integer]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::ActionStatResponse]
    def initialize(bounces:, bounces_address_changed:, bounces_challenge_response:, bounces_dns_failure:,
                   bounces_full_mailbox:, bounces_hard:, bounces_mail_blocked:, bounces_soft:, bounces_transient:, unique_clicks:, forwards:, implied_opens:, unique_opens:, unopens:, clicks:, opens:, spams:, spam_rate:, unsubscribes:, sent_emails:, additional_properties: nil)
      @bounces = bounces
      @bounces_address_changed = bounces_address_changed
      @bounces_challenge_response = bounces_challenge_response
      @bounces_dns_failure = bounces_dns_failure
      @bounces_full_mailbox = bounces_full_mailbox
      @bounces_hard = bounces_hard
      @bounces_mail_blocked = bounces_mail_blocked
      @bounces_soft = bounces_soft
      @bounces_transient = bounces_transient
      @unique_clicks = unique_clicks
      @forwards = forwards
      @implied_opens = implied_opens
      @unique_opens = unique_opens
      @unopens = unopens
      @clicks = clicks
      @opens = opens
      @spams = spams
      @spam_rate = spam_rate
      @unsubscribes = unsubscribes
      @sent_emails = sent_emails
      @additional_properties = additional_properties
      @_field_set = {
        "bounces": bounces,
        "bounces_address_changed": bounces_address_changed,
        "bounces_challenge_response": bounces_challenge_response,
        "bounces_dns_failure": bounces_dns_failure,
        "bounces_full_mailbox": bounces_full_mailbox,
        "bounces_hard": bounces_hard,
        "bounces_mail_blocked": bounces_mail_blocked,
        "bounces_soft": bounces_soft,
        "bounces_transient": bounces_transient,
        "unique_clicks": unique_clicks,
        "forwards": forwards,
        "implied_opens": implied_opens,
        "unique_opens": unique_opens,
        "unopens": unopens,
        "clicks": clicks,
        "opens": opens,
        "spams": spams,
        "spam_rate": spam_rate,
        "unsubscribes": unsubscribes,
        "sent_emails": sent_emails
      }
    end

    # Deserialize a JSON object to an instance of ActionStatResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::ActionStatResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      bounces = struct["bounces"]
      bounces_address_changed = struct["bounces_address_changed"]
      bounces_challenge_response = struct["bounces_challenge_response"]
      bounces_dns_failure = struct["bounces_dns_failure"]
      bounces_full_mailbox = struct["bounces_full_mailbox"]
      bounces_hard = struct["bounces_hard"]
      bounces_mail_blocked = struct["bounces_mail_blocked"]
      bounces_soft = struct["bounces_soft"]
      bounces_transient = struct["bounces_transient"]
      unique_clicks = struct["unique_clicks"]
      forwards = struct["forwards"]
      implied_opens = struct["implied_opens"]
      unique_opens = struct["unique_opens"]
      unopens = struct["unopens"]
      clicks = struct["clicks"]
      opens = struct["opens"]
      spams = struct["spams"]
      spam_rate = struct["spam_rate"]
      unsubscribes = struct["unsubscribes"]
      sent_emails = struct["sent_emails"]
      new(
        bounces: bounces,
        bounces_address_changed: bounces_address_changed,
        bounces_challenge_response: bounces_challenge_response,
        bounces_dns_failure: bounces_dns_failure,
        bounces_full_mailbox: bounces_full_mailbox,
        bounces_hard: bounces_hard,
        bounces_mail_blocked: bounces_mail_blocked,
        bounces_soft: bounces_soft,
        bounces_transient: bounces_transient,
        unique_clicks: unique_clicks,
        forwards: forwards,
        implied_opens: implied_opens,
        unique_opens: unique_opens,
        unopens: unopens,
        clicks: clicks,
        opens: opens,
        spams: spams,
        spam_rate: spam_rate,
        unsubscribes: unsubscribes,
        sent_emails: sent_emails,
        additional_properties: struct
      )
    end

    # Serialize an instance of ActionStatResponse to a JSON object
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
      obj.bounces.is_a?(Integer) != false || raise("Passed value for field obj.bounces is not the expected type, validation failed.")
      obj.bounces_address_changed.is_a?(Integer) != false || raise("Passed value for field obj.bounces_address_changed is not the expected type, validation failed.")
      obj.bounces_challenge_response.is_a?(Integer) != false || raise("Passed value for field obj.bounces_challenge_response is not the expected type, validation failed.")
      obj.bounces_dns_failure.is_a?(Integer) != false || raise("Passed value for field obj.bounces_dns_failure is not the expected type, validation failed.")
      obj.bounces_full_mailbox.is_a?(Integer) != false || raise("Passed value for field obj.bounces_full_mailbox is not the expected type, validation failed.")
      obj.bounces_hard.is_a?(Integer) != false || raise("Passed value for field obj.bounces_hard is not the expected type, validation failed.")
      obj.bounces_mail_blocked.is_a?(Integer) != false || raise("Passed value for field obj.bounces_mail_blocked is not the expected type, validation failed.")
      obj.bounces_soft.is_a?(Integer) != false || raise("Passed value for field obj.bounces_soft is not the expected type, validation failed.")
      obj.bounces_transient.is_a?(Integer) != false || raise("Passed value for field obj.bounces_transient is not the expected type, validation failed.")
      obj.unique_clicks.is_a?(Integer) != false || raise("Passed value for field obj.unique_clicks is not the expected type, validation failed.")
      obj.forwards.is_a?(Integer) != false || raise("Passed value for field obj.forwards is not the expected type, validation failed.")
      obj.implied_opens.is_a?(Integer) != false || raise("Passed value for field obj.implied_opens is not the expected type, validation failed.")
      obj.unique_opens.is_a?(Integer) != false || raise("Passed value for field obj.unique_opens is not the expected type, validation failed.")
      obj.unopens.is_a?(Integer) != false || raise("Passed value for field obj.unopens is not the expected type, validation failed.")
      obj.clicks.is_a?(Integer) != false || raise("Passed value for field obj.clicks is not the expected type, validation failed.")
      obj.opens.is_a?(Integer) != false || raise("Passed value for field obj.opens is not the expected type, validation failed.")
      obj.spams.is_a?(Integer) != false || raise("Passed value for field obj.spams is not the expected type, validation failed.")
      obj.spam_rate.is_a?(Float) != false || raise("Passed value for field obj.spam_rate is not the expected type, validation failed.")
      obj.unsubscribes.is_a?(Integer) != false || raise("Passed value for field obj.unsubscribes is not the expected type, validation failed.")
      obj.sent_emails.is_a?(Integer) != false || raise("Passed value for field obj.sent_emails is not the expected type, validation failed.")
    end
  end
end
