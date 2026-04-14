using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record EmailApiLogResponse
{
    /// <summary>
    /// Log entry ID
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Type of event
    /// </summary>
    [JsonPropertyName("type")]
    public required EmailApiEventType Type { get; set; }

    /// <summary>
    /// ID of the email
    /// </summary>
    [JsonPropertyName("email_id")]
    public required string EmailId { get; set; }

    /// <summary>
    /// Time of the event
    /// </summary>
    [JsonPropertyName("time")]
    public required OneOf<int, DateTime> Time { get; set; }

    /// <summary>
    /// Recipient email address
    /// </summary>
    [JsonPropertyName("email")]
    public string? Email { get; set; }

    /// <summary>
    /// Email subject line
    /// </summary>
    [JsonPropertyName("subject")]
    public string? Subject { get; set; }

    /// <summary>
    /// Email delivery provider
    /// </summary>
    [JsonPropertyName("provider")]
    public string? Provider { get; set; }

    /// <summary>
    /// Tags associated with the email
    /// </summary>
    [JsonPropertyName("tags")]
    public IEnumerable<string>? Tags { get; set; }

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
    /// Additional metadata for the event
    /// </summary>
    [JsonPropertyName("metadata")]
    public object? Metadata { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
