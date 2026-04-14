using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailStatResponse
{
    /// <summary>
    /// Date as Unix timestamp
    /// </summary>
    [JsonPropertyName("date")]
    public required int Date { get; set; }

    /// <summary>
    /// Number of emails sent on this date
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
    /// Percentage of spam complaints
    /// </summary>
    [JsonPropertyName("spam_rate")]
    public required double SpamRate { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
