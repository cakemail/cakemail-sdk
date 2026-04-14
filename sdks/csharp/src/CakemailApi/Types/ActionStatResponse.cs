using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActionStatResponse
{
    [JsonPropertyName("bounces")]
    public required int Bounces { get; set; }

    [JsonPropertyName("bounces_address_changed")]
    public required int BouncesAddressChanged { get; set; }

    [JsonPropertyName("bounces_challenge_response")]
    public required int BouncesChallengeResponse { get; set; }

    [JsonPropertyName("bounces_dns_failure")]
    public required int BouncesDnsFailure { get; set; }

    [JsonPropertyName("bounces_full_mailbox")]
    public required int BouncesFullMailbox { get; set; }

    [JsonPropertyName("bounces_hard")]
    public required int BouncesHard { get; set; }

    [JsonPropertyName("bounces_mail_blocked")]
    public required int BouncesMailBlocked { get; set; }

    [JsonPropertyName("bounces_soft")]
    public required int BouncesSoft { get; set; }

    [JsonPropertyName("bounces_transient")]
    public required int BouncesTransient { get; set; }

    [JsonPropertyName("unique_clicks")]
    public required int UniqueClicks { get; set; }

    [JsonPropertyName("forwards")]
    public required int Forwards { get; set; }

    [JsonPropertyName("implied_opens")]
    public required int ImpliedOpens { get; set; }

    [JsonPropertyName("unique_opens")]
    public required int UniqueOpens { get; set; }

    [JsonPropertyName("unopens")]
    public required int Unopens { get; set; }

    [JsonPropertyName("clicks")]
    public required int Clicks { get; set; }

    [JsonPropertyName("opens")]
    public required int Opens { get; set; }

    [JsonPropertyName("spams")]
    public required int Spams { get; set; }

    [JsonPropertyName("spam_rate")]
    public required double SpamRate { get; set; }

    [JsonPropertyName("unsubscribes")]
    public required int Unsubscribes { get; set; }

    [JsonPropertyName("sent_emails")]
    public required int SentEmails { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
