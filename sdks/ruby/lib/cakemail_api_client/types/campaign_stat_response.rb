# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class CampaignStatResponse
    # @return [Integer] Number of active email addresses
    attr_reader :active_emails
    # @return [Integer] Total number of bounced emails
    attr_reader :bounces
    # @return [Float] Percentage of emails that bounced
    attr_reader :bounce_rate
    # @return [Integer] Bounces due to address change
    attr_reader :bounces_address_changed
    # @return [Integer] Bounces due to challenge-response
    attr_reader :bounces_challenge_response
    # @return [Integer] Bounces due to DNS failure
    attr_reader :bounces_dns_failure
    # @return [Integer] Bounces due to full mailbox
    attr_reader :bounces_full_mailbox
    # @return [Integer] Number of hard bounces
    attr_reader :bounces_hard
    # @return [Integer] Bounces due to mail being blocked
    attr_reader :bounces_mail_blocked
    # @return [Integer] Number of soft bounces
    attr_reader :bounces_soft
    # @return [Integer] Number of transient bounces
    attr_reader :bounces_transient
    # @return [Integer] Total number of link clicks
    attr_reader :clicks
    # @return [Float] Percentage of delivered emails clicked
    attr_reader :click_rate
    # @return [Float] Percentage of opened emails clicked
    attr_reader :clickthru_rate
    # @return [Integer] Number of email forwards
    attr_reader :forwards
    # @return [Integer] Opens inferred from clicks
    attr_reader :implied_opens
    # @return [Integer] Total number of email opens
    attr_reader :opens
    # @return [Float] Percentage of delivered emails opened
    attr_reader :open_rate
    # @return [Integer] Number of spam complaints
    attr_reader :spams
    # @return [Integer] Number of emails clicked at least once
    attr_reader :unique_clicks
    # @return [Integer] Number of emails opened at least once
    attr_reader :unique_opens
    # @return [Integer] Number of emails never opened
    attr_reader :unopens
    # @return [Float] Percentage of emails never opened
    attr_reader :unopen_rate
    # @return [Integer] Number of unsubscribes
    attr_reader :unsubscribes
    # @return [Float] Percentage of unsubscribes
    attr_reader :unsubscribe_rate
    # @return [Float] Percentage of spam complaints
    attr_reader :spam_rate
    # @return [Integer] Total number of emails sent
    attr_reader :sent_emails
    # @return [Float] Percentage of emails successfully sent
    attr_reader :sent_rate
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param active_emails [Integer] Number of active email addresses
    # @param bounces [Integer] Total number of bounced emails
    # @param bounce_rate [Float] Percentage of emails that bounced
    # @param bounces_address_changed [Integer] Bounces due to address change
    # @param bounces_challenge_response [Integer] Bounces due to challenge-response
    # @param bounces_dns_failure [Integer] Bounces due to DNS failure
    # @param bounces_full_mailbox [Integer] Bounces due to full mailbox
    # @param bounces_hard [Integer] Number of hard bounces
    # @param bounces_mail_blocked [Integer] Bounces due to mail being blocked
    # @param bounces_soft [Integer] Number of soft bounces
    # @param bounces_transient [Integer] Number of transient bounces
    # @param clicks [Integer] Total number of link clicks
    # @param click_rate [Float] Percentage of delivered emails clicked
    # @param clickthru_rate [Float] Percentage of opened emails clicked
    # @param forwards [Integer] Number of email forwards
    # @param implied_opens [Integer] Opens inferred from clicks
    # @param opens [Integer] Total number of email opens
    # @param open_rate [Float] Percentage of delivered emails opened
    # @param spams [Integer] Number of spam complaints
    # @param unique_clicks [Integer] Number of emails clicked at least once
    # @param unique_opens [Integer] Number of emails opened at least once
    # @param unopens [Integer] Number of emails never opened
    # @param unopen_rate [Float] Percentage of emails never opened
    # @param unsubscribes [Integer] Number of unsubscribes
    # @param unsubscribe_rate [Float] Percentage of unsubscribes
    # @param spam_rate [Float] Percentage of spam complaints
    # @param sent_emails [Integer] Total number of emails sent
    # @param sent_rate [Float] Percentage of emails successfully sent
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CampaignStatResponse]
    def initialize(active_emails:, bounces:, bounce_rate:, bounces_address_changed:, bounces_challenge_response:,
                   bounces_dns_failure:, bounces_full_mailbox:, bounces_hard:, bounces_mail_blocked:, bounces_soft:, bounces_transient:, clicks:, click_rate:, clickthru_rate:, forwards:, implied_opens:, opens:, open_rate:, spams:, unique_clicks:, unique_opens:, unopens:, unopen_rate:, unsubscribes:, unsubscribe_rate:, spam_rate:, sent_emails:, sent_rate:, additional_properties: nil)
      @active_emails = active_emails
      @bounces = bounces
      @bounce_rate = bounce_rate
      @bounces_address_changed = bounces_address_changed
      @bounces_challenge_response = bounces_challenge_response
      @bounces_dns_failure = bounces_dns_failure
      @bounces_full_mailbox = bounces_full_mailbox
      @bounces_hard = bounces_hard
      @bounces_mail_blocked = bounces_mail_blocked
      @bounces_soft = bounces_soft
      @bounces_transient = bounces_transient
      @clicks = clicks
      @click_rate = click_rate
      @clickthru_rate = clickthru_rate
      @forwards = forwards
      @implied_opens = implied_opens
      @opens = opens
      @open_rate = open_rate
      @spams = spams
      @unique_clicks = unique_clicks
      @unique_opens = unique_opens
      @unopens = unopens
      @unopen_rate = unopen_rate
      @unsubscribes = unsubscribes
      @unsubscribe_rate = unsubscribe_rate
      @spam_rate = spam_rate
      @sent_emails = sent_emails
      @sent_rate = sent_rate
      @additional_properties = additional_properties
      @_field_set = {
        "active_emails": active_emails,
        "bounces": bounces,
        "bounce_rate": bounce_rate,
        "bounces_address_changed": bounces_address_changed,
        "bounces_challenge_response": bounces_challenge_response,
        "bounces_dns_failure": bounces_dns_failure,
        "bounces_full_mailbox": bounces_full_mailbox,
        "bounces_hard": bounces_hard,
        "bounces_mail_blocked": bounces_mail_blocked,
        "bounces_soft": bounces_soft,
        "bounces_transient": bounces_transient,
        "clicks": clicks,
        "click_rate": click_rate,
        "clickthru_rate": clickthru_rate,
        "forwards": forwards,
        "implied_opens": implied_opens,
        "opens": opens,
        "open_rate": open_rate,
        "spams": spams,
        "unique_clicks": unique_clicks,
        "unique_opens": unique_opens,
        "unopens": unopens,
        "unopen_rate": unopen_rate,
        "unsubscribes": unsubscribes,
        "unsubscribe_rate": unsubscribe_rate,
        "spam_rate": spam_rate,
        "sent_emails": sent_emails,
        "sent_rate": sent_rate
      }
    end

    # Deserialize a JSON object to an instance of CampaignStatResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CampaignStatResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      active_emails = struct["active_emails"]
      bounces = struct["bounces"]
      bounce_rate = struct["bounce_rate"]
      bounces_address_changed = struct["bounces_address_changed"]
      bounces_challenge_response = struct["bounces_challenge_response"]
      bounces_dns_failure = struct["bounces_dns_failure"]
      bounces_full_mailbox = struct["bounces_full_mailbox"]
      bounces_hard = struct["bounces_hard"]
      bounces_mail_blocked = struct["bounces_mail_blocked"]
      bounces_soft = struct["bounces_soft"]
      bounces_transient = struct["bounces_transient"]
      clicks = struct["clicks"]
      click_rate = struct["click_rate"]
      clickthru_rate = struct["clickthru_rate"]
      forwards = struct["forwards"]
      implied_opens = struct["implied_opens"]
      opens = struct["opens"]
      open_rate = struct["open_rate"]
      spams = struct["spams"]
      unique_clicks = struct["unique_clicks"]
      unique_opens = struct["unique_opens"]
      unopens = struct["unopens"]
      unopen_rate = struct["unopen_rate"]
      unsubscribes = struct["unsubscribes"]
      unsubscribe_rate = struct["unsubscribe_rate"]
      spam_rate = struct["spam_rate"]
      sent_emails = struct["sent_emails"]
      sent_rate = struct["sent_rate"]
      new(
        active_emails: active_emails,
        bounces: bounces,
        bounce_rate: bounce_rate,
        bounces_address_changed: bounces_address_changed,
        bounces_challenge_response: bounces_challenge_response,
        bounces_dns_failure: bounces_dns_failure,
        bounces_full_mailbox: bounces_full_mailbox,
        bounces_hard: bounces_hard,
        bounces_mail_blocked: bounces_mail_blocked,
        bounces_soft: bounces_soft,
        bounces_transient: bounces_transient,
        clicks: clicks,
        click_rate: click_rate,
        clickthru_rate: clickthru_rate,
        forwards: forwards,
        implied_opens: implied_opens,
        opens: opens,
        open_rate: open_rate,
        spams: spams,
        unique_clicks: unique_clicks,
        unique_opens: unique_opens,
        unopens: unopens,
        unopen_rate: unopen_rate,
        unsubscribes: unsubscribes,
        unsubscribe_rate: unsubscribe_rate,
        spam_rate: spam_rate,
        sent_emails: sent_emails,
        sent_rate: sent_rate,
        additional_properties: struct
      )
    end

    # Serialize an instance of CampaignStatResponse to a JSON object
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
      obj.active_emails.is_a?(Integer) != false || raise("Passed value for field obj.active_emails is not the expected type, validation failed.")
      obj.bounces.is_a?(Integer) != false || raise("Passed value for field obj.bounces is not the expected type, validation failed.")
      obj.bounce_rate.is_a?(Float) != false || raise("Passed value for field obj.bounce_rate is not the expected type, validation failed.")
      obj.bounces_address_changed.is_a?(Integer) != false || raise("Passed value for field obj.bounces_address_changed is not the expected type, validation failed.")
      obj.bounces_challenge_response.is_a?(Integer) != false || raise("Passed value for field obj.bounces_challenge_response is not the expected type, validation failed.")
      obj.bounces_dns_failure.is_a?(Integer) != false || raise("Passed value for field obj.bounces_dns_failure is not the expected type, validation failed.")
      obj.bounces_full_mailbox.is_a?(Integer) != false || raise("Passed value for field obj.bounces_full_mailbox is not the expected type, validation failed.")
      obj.bounces_hard.is_a?(Integer) != false || raise("Passed value for field obj.bounces_hard is not the expected type, validation failed.")
      obj.bounces_mail_blocked.is_a?(Integer) != false || raise("Passed value for field obj.bounces_mail_blocked is not the expected type, validation failed.")
      obj.bounces_soft.is_a?(Integer) != false || raise("Passed value for field obj.bounces_soft is not the expected type, validation failed.")
      obj.bounces_transient.is_a?(Integer) != false || raise("Passed value for field obj.bounces_transient is not the expected type, validation failed.")
      obj.clicks.is_a?(Integer) != false || raise("Passed value for field obj.clicks is not the expected type, validation failed.")
      obj.click_rate.is_a?(Float) != false || raise("Passed value for field obj.click_rate is not the expected type, validation failed.")
      obj.clickthru_rate.is_a?(Float) != false || raise("Passed value for field obj.clickthru_rate is not the expected type, validation failed.")
      obj.forwards.is_a?(Integer) != false || raise("Passed value for field obj.forwards is not the expected type, validation failed.")
      obj.implied_opens.is_a?(Integer) != false || raise("Passed value for field obj.implied_opens is not the expected type, validation failed.")
      obj.opens.is_a?(Integer) != false || raise("Passed value for field obj.opens is not the expected type, validation failed.")
      obj.open_rate.is_a?(Float) != false || raise("Passed value for field obj.open_rate is not the expected type, validation failed.")
      obj.spams.is_a?(Integer) != false || raise("Passed value for field obj.spams is not the expected type, validation failed.")
      obj.unique_clicks.is_a?(Integer) != false || raise("Passed value for field obj.unique_clicks is not the expected type, validation failed.")
      obj.unique_opens.is_a?(Integer) != false || raise("Passed value for field obj.unique_opens is not the expected type, validation failed.")
      obj.unopens.is_a?(Integer) != false || raise("Passed value for field obj.unopens is not the expected type, validation failed.")
      obj.unopen_rate.is_a?(Float) != false || raise("Passed value for field obj.unopen_rate is not the expected type, validation failed.")
      obj.unsubscribes.is_a?(Integer) != false || raise("Passed value for field obj.unsubscribes is not the expected type, validation failed.")
      obj.unsubscribe_rate.is_a?(Float) != false || raise("Passed value for field obj.unsubscribe_rate is not the expected type, validation failed.")
      obj.spam_rate.is_a?(Float) != false || raise("Passed value for field obj.spam_rate is not the expected type, validation failed.")
      obj.sent_emails.is_a?(Integer) != false || raise("Passed value for field obj.sent_emails is not the expected type, validation failed.")
      obj.sent_rate.is_a?(Float) != false || raise("Passed value for field obj.sent_rate is not the expected type, validation failed.")
    end
  end
end
