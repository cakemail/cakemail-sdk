using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignLogResponse
{
    /// <summary>
    /// Log entry ID
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// ID of the contact
    /// </summary>
    [JsonPropertyName("contact_id")]
    public required int ContactId { get; set; }

    /// <summary>
    /// Contact email address
    /// </summary>
    [JsonPropertyName("email")]
    public string? Email { get; set; }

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
    /// Number of times this event occurred
    /// </summary>
    [JsonPropertyName("occurrences")]
    public int? Occurrences { get; set; }

    /// <summary>
    /// URL that was clicked
    /// </summary>
    [JsonPropertyName("clickthru_url")]
    public string? ClickthruUrl { get; set; }

    /// <summary>
    /// User agent details
    /// </summary>
    [JsonPropertyName("user_agent")]
    public UserInfo? UserAgent { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
