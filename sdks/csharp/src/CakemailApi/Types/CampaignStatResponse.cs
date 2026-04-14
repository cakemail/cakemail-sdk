using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignStatResponse
{
    /// <summary>
    /// Number of active email addresses
    /// </summary>
    [JsonPropertyName("active_emails")]
    public required int ActiveEmails { get; set; }

    /// <summary>
    /// Total number of bounced emails
    /// </summary>
    [JsonPropertyName("bounces")]
    public required int Bounces { get; set; }

    /// <summary>
    /// Percentage of emails that bounced
    /// </summary>
    [JsonPropertyName("bounce_rate")]
    public required double BounceRate { get; set; }

    /// <summary>
    /// Bounces due to address change
    /// </summary>
    [JsonPropertyName("bounces_address_changed")]
    public required int BouncesAddressChanged { get; set; }

    /// <summary>
    /// Bounces due to challenge-response
    /// </summary>
    [JsonPropertyName("bounces_challenge_response")]
    public required int BouncesChallengeResponse { get; set; }

    /// <summary>
    /// Bounces due to DNS failure
    /// </summary>
    [JsonPropertyName("bounces_dns_failure")]
    public required int BouncesDnsFailure { get; set; }

    /// <summary>
    /// Bounces due to full mailbox
    /// </summary>
    [JsonPropertyName("bounces_full_mailbox")]
    public required int BouncesFullMailbox { get; set; }

    /// <summary>
    /// Number of hard bounces
    /// </summary>
    [JsonPropertyName("bounces_hard")]
    public required int BouncesHard { get; set; }

    /// <summary>
    /// Bounces due to mail being blocked
    /// </summary>
    [JsonPropertyName("bounces_mail_blocked")]
    public required int BouncesMailBlocked { get; set; }

    /// <summary>
    /// Number of soft bounces
    /// </summary>
    [JsonPropertyName("bounces_soft")]
    public required int BouncesSoft { get; set; }

    /// <summary>
    /// Number of transient bounces
    /// </summary>
    [JsonPropertyName("bounces_transient")]
    public required int BouncesTransient { get; set; }

    /// <summary>
    /// Total number of link clicks
    /// </summary>
    [JsonPropertyName("clicks")]
    public required int Clicks { get; set; }

    /// <summary>
    /// Percentage of delivered emails clicked
    /// </summary>
    [JsonPropertyName("click_rate")]
    public required double ClickRate { get; set; }

    /// <summary>
    /// Percentage of opened emails clicked
    /// </summary>
    [JsonPropertyName("clickthru_rate")]
    public required double ClickthruRate { get; set; }

    /// <summary>
    /// Number of email forwards
    /// </summary>
    [JsonPropertyName("forwards")]
    public required int Forwards { get; set; }

    /// <summary>
    /// Opens inferred from clicks
    /// </summary>
    [JsonPropertyName("implied_opens")]
    public required int ImpliedOpens { get; set; }

    /// <summary>
    /// Total number of email opens
    /// </summary>
    [JsonPropertyName("opens")]
    public required int Opens { get; set; }

    /// <summary>
    /// Percentage of delivered emails opened
    /// </summary>
    [JsonPropertyName("open_rate")]
    public required double OpenRate { get; set; }

    /// <summary>
    /// Number of spam complaints
    /// </summary>
    [JsonPropertyName("spams")]
    public required int Spams { get; set; }

    /// <summary>
    /// Number of emails clicked at least once
    /// </summary>
    [JsonPropertyName("unique_clicks")]
    public required int UniqueClicks { get; set; }

    /// <summary>
    /// Number of emails opened at least once
    /// </summary>
    [JsonPropertyName("unique_opens")]
    public required int UniqueOpens { get; set; }

    /// <summary>
    /// Number of emails never opened
    /// </summary>
    [JsonPropertyName("unopens")]
    public required int Unopens { get; set; }

    /// <summary>
    /// Percentage of emails never opened
    /// </summary>
    [JsonPropertyName("unopen_rate")]
    public required double UnopenRate { get; set; }

    /// <summary>
    /// Number of unsubscribes
    /// </summary>
    [JsonPropertyName("unsubscribes")]
    public required int Unsubscribes { get; set; }

    /// <summary>
    /// Percentage of unsubscribes
    /// </summary>
    [JsonPropertyName("unsubscribe_rate")]
    public required double UnsubscribeRate { get; set; }

    /// <summary>
    /// Percentage of spam complaints
    /// </summary>
    [JsonPropertyName("spam_rate")]
    public required double SpamRate { get; set; }

    /// <summary>
    /// Total number of emails sent
    /// </summary>
    [JsonPropertyName("sent_emails")]
    public required int SentEmails { get; set; }

    /// <summary>
    /// Percentage of emails successfully sent
    /// </summary>
    [JsonPropertyName("sent_rate")]
    public required double SentRate { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
