using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetEmailResponse
{
    /// <summary>
    /// Unique identifier of the email
    /// </summary>
    [JsonPropertyName("email_id")]
    public required string EmailId { get; set; }

    /// <summary>
    /// Current delivery status of the email
    /// </summary>
    [JsonPropertyName("status")]
    public required EmailApiEventType Status { get; set; }

    /// <summary>
    /// Recipient email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Email delivery provider
    /// </summary>
    [JsonPropertyName("provider")]
    public string? Provider { get; set; }

    /// <summary>
    /// Submission timestamp as Unix epoch
    /// </summary>
    [JsonPropertyName("submitted_time")]
    public required int SubmittedTime { get; set; }

    /// <summary>
    /// Whether recipient unsubscribed
    /// </summary>
    [JsonPropertyName("unsubscribed")]
    public bool? Unsubscribed { get; set; }

    /// <summary>
    /// Whether recipient globally unsubscribed
    /// </summary>
    [JsonPropertyName("global_unsubscribed")]
    public bool? GlobalUnsubscribed { get; set; }

    /// <summary>
    /// Whether the email soft bounced
    /// </summary>
    [JsonPropertyName("soft_bounced")]
    public bool? SoftBounced { get; set; }

    /// <summary>
    /// Whether the email hard bounced
    /// </summary>
    [JsonPropertyName("hard_bounced")]
    public bool? HardBounced { get; set; }

    /// <summary>
    /// Whether the email was reported as spam
    /// </summary>
    [JsonPropertyName("reported_as_spam")]
    public bool? ReportedAsSpam { get; set; }

    /// <summary>
    /// Number of times the email was opened
    /// </summary>
    [JsonPropertyName("open")]
    public int? Open { get; set; }

    /// <summary>
    /// Number of link clicks in the email
    /// </summary>
    [JsonPropertyName("click")]
    public int? Click { get; set; }

    /// <summary>
    /// ID of the contact list
    /// </summary>
    [JsonPropertyName("list_id")]
    public int? ListId { get; set; }

    /// <summary>
    /// Tags associated with the email
    /// </summary>
    [JsonPropertyName("tags")]
    public IEnumerable<string>? Tags { get; set; }

    /// <summary>
    /// Sender information
    /// </summary>
    [JsonPropertyName("sender")]
    public required EmailSenderResponse Sender { get; set; }

    /// <summary>
    /// Email content details
    /// </summary>
    [JsonPropertyName("content")]
    public required EmailContentResponse Content { get; set; }

    /// <summary>
    /// Tracking configuration
    /// </summary>
    [JsonPropertyName("tracking")]
    public required EmailTrackingResponse Tracking { get; set; }

    /// <summary>
    /// Additional email headers
    /// </summary>
    [JsonPropertyName("additional_headers")]
    public IEnumerable<AdditionalEmailHeader>? AdditionalHeaders { get; set; }

    /// <summary>
    /// URL to the email thumbnail image
    /// </summary>
    [JsonPropertyName("thumbnail_url")]
    public string? ThumbnailUrl { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
