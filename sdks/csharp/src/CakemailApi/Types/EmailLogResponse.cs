using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailLogResponse
{
    /// <summary>
    /// Type of event
    /// </summary>
    [JsonPropertyName("type")]
    public EventTypeResponse? Type { get; set; }

    /// <summary>
    /// Unix timestamp of the event
    /// </summary>
    [JsonPropertyName("timestamp")]
    public int? Timestamp { get; set; }

    /// <summary>
    /// Recipient email address
    /// </summary>
    [JsonPropertyName("email")]
    public string? Email { get; set; }

    /// <summary>
    /// ID of the email
    /// </summary>
    [JsonPropertyName("email_id")]
    public int? EmailId { get; set; }

    /// <summary>
    /// ID of the contact list
    /// </summary>
    [JsonPropertyName("group_id")]
    public int? GroupId { get; set; }

    /// <summary>
    /// User agent details
    /// </summary>
    [JsonPropertyName("user_agent")]
    public UserInfo? UserAgent { get; set; }

    /// <summary>
    /// URL that was clicked
    /// </summary>
    [JsonPropertyName("clickthru_url")]
    public string? ClickthruUrl { get; set; }

    /// <summary>
    /// Delivery status notification message
    /// </summary>
    [JsonPropertyName("dsn_message")]
    public string? DsnMessage { get; set; }

    /// <summary>
    /// Sender display name
    /// </summary>
    [JsonPropertyName("sender_name")]
    public string? SenderName { get; set; }

    /// <summary>
    /// Sender email address
    /// </summary>
    [JsonPropertyName("sender_email")]
    public string? SenderEmail { get; set; }

    /// <summary>
    /// Source IP address
    /// </summary>
    [JsonPropertyName("source_ip")]
    public string? SourceIp { get; set; }

    /// <summary>
    /// Envelope sender address
    /// </summary>
    [JsonPropertyName("envelope_from")]
    public string? EnvelopeFrom { get; set; }

    /// <summary>
    /// Additional email headers
    /// </summary>
    [JsonPropertyName("additional_headers")]
    public IEnumerable<AdditionalEmailHeader>? AdditionalHeaders { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
