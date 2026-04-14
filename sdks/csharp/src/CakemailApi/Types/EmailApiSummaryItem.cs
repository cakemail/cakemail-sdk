using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record EmailApiSummaryItem
{
    /// <summary>
    /// ID of the email
    /// </summary>
    [JsonPropertyName("email_id")]
    public required string EmailId { get; set; }

    /// <summary>
    /// Current status of the email
    /// </summary>
    [JsonPropertyName("status")]
    public required EmailApiEventType Status { get; set; }

    /// <summary>
    /// Recipient email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Email subject line
    /// </summary>
    [JsonPropertyName("subject")]
    public string? Subject { get; set; }

    /// <summary>
    /// Tags associated with the email
    /// </summary>
    [JsonPropertyName("tags")]
    public IEnumerable<string>? Tags { get; set; }

    /// <summary>
    /// Email delivery provider
    /// </summary>
    [JsonPropertyName("provider")]
    public string? Provider { get; set; }

    /// <summary>
    /// Time the email was submitted
    /// </summary>
    [JsonPropertyName("submitted_time")]
    public required OneOf<int, DateTime> SubmittedTime { get; set; }

    /// <summary>
    /// Time the email was delivered
    /// </summary>
    [JsonPropertyName("delivered_time")]
    public OneOf<int, DateTime>? DeliveredTime { get; set; }

    /// <summary>
    /// Time of the first open
    /// </summary>
    [JsonPropertyName("first_open_time")]
    public OneOf<int, DateTime>? FirstOpenTime { get; set; }

    /// <summary>
    /// Time of the first click
    /// </summary>
    [JsonPropertyName("first_click_time")]
    public OneOf<int, DateTime>? FirstClickTime { get; set; }

    /// <summary>
    /// Time of the first engagement (open or click)
    /// </summary>
    [JsonPropertyName("first_engagement_time")]
    public OneOf<int, DateTime>? FirstEngagementTime { get; set; }

    /// <summary>
    /// Time of the most recent engagement
    /// </summary>
    [JsonPropertyName("last_engagement_time")]
    public OneOf<int, DateTime>? LastEngagementTime { get; set; }

    /// <summary>
    /// Whether the recipient unsubscribed
    /// </summary>
    [JsonPropertyName("unsubscribed")]
    public bool? Unsubscribed { get; set; }

    /// <summary>
    /// Whether the recipient globally unsubscribed
    /// </summary>
    [JsonPropertyName("global_unsubscribed")]
    public bool? GlobalUnsubscribed { get; set; }

    /// <summary>
    /// Whether the email soft bounced
    /// </summary>
    [JsonPropertyName("soft_bounce")]
    public bool? SoftBounce { get; set; }

    /// <summary>
    /// Whether the email hard bounced
    /// </summary>
    [JsonPropertyName("hard_bounce")]
    public bool? HardBounce { get; set; }

    /// <summary>
    /// Whether the email was reported as spam
    /// </summary>
    [JsonPropertyName("reported_as_spam")]
    public bool? ReportedAsSpam { get; set; }

    /// <summary>
    /// Total number of opens
    /// </summary>
    [JsonPropertyName("open")]
    public int? Open { get; set; }

    /// <summary>
    /// Total number of clicks
    /// </summary>
    [JsonPropertyName("click")]
    public int? Click { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
