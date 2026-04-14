using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListLogResponse
{
    /// <summary>
    /// Log entry ID
    /// </summary>
    [JsonPropertyName("id")]
    public int? Id { get; set; }

    /// <summary>
    /// ID of the contact
    /// </summary>
    [JsonPropertyName("contact_id")]
    public int? ContactId { get; set; }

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
    /// User agent details
    /// </summary>
    [JsonPropertyName("user_agent")]
    public UserInfo? UserAgent { get; set; }

    /// <summary>
    /// ID of the associated campaign
    /// </summary>
    [JsonPropertyName("campaign_id")]
    public int? CampaignId { get; set; }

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
    /// Reason given for unsubscribing
    /// </summary>
    [JsonPropertyName("unsub_reason")]
    public string? UnsubReason { get; set; }

    /// <summary>
    /// Type of subscription event
    /// </summary>
    [JsonPropertyName("subscription_type")]
    public SubscriptionTypeResponse? SubscriptionType { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
