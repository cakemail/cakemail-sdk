using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListStatResponse
{
    /// <summary>
    /// Number of active contacts
    /// </summary>
    [JsonPropertyName("active_contacts")]
    public required int ActiveContacts { get; set; }

    /// <summary>
    /// Number of contacts pending confirmation
    /// </summary>
    [JsonPropertyName("pending_contacts")]
    public required int PendingContacts { get; set; }

    /// <summary>
    /// Number of invalid contacts
    /// </summary>
    [JsonPropertyName("invalid_contacts")]
    public required int InvalidContacts { get; set; }

    /// <summary>
    /// Number of unsubscribed contacts
    /// </summary>
    [JsonPropertyName("unsubscribed_contacts")]
    public required int UnsubscribedContacts { get; set; }

    /// <summary>
    /// Number of flagged contacts
    /// </summary>
    [JsonPropertyName("flagged_contacts")]
    public required int FlaggedContacts { get; set; }

    /// <summary>
    /// Number of deleted contacts
    /// </summary>
    [JsonPropertyName("deleted_contacts")]
    public required int DeletedContacts { get; set; }

    /// <summary>
    /// Total number of emails sent
    /// </summary>
    [JsonPropertyName("sent_emails")]
    public required int SentEmails { get; set; }

    /// <summary>
    /// Percentage of delivered emails opened
    /// </summary>
    [JsonPropertyName("open_rate")]
    public required double OpenRate { get; set; }

    /// <summary>
    /// Percentage of emails that bounced
    /// </summary>
    [JsonPropertyName("bounce_rate")]
    public required double BounceRate { get; set; }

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
    /// Percentage of unsubscribes
    /// </summary>
    [JsonPropertyName("unsubscribe_rate")]
    public required double UnsubscribeRate { get; set; }

    /// <summary>
    /// Percentage of spam complaints
    /// </summary>
    [JsonPropertyName("spam_rate")]
    public required double SpamRate { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
