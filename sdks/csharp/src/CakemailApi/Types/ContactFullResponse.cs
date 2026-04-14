using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ContactFullResponse
{
    /// <summary>
    /// Unique contact identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Contact email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Subscription status: active, unsubscribed, or deleted
    /// </summary>
    [JsonPropertyName("status")]
    public required string Status { get; set; }

    /// <summary>
    /// Subscription timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("subscribed_on")]
    public required int SubscribedOn { get; set; }

    /// <summary>
    /// Type of last bounce (none, soft, or hard)
    /// </summary>
    [JsonPropertyName("last_bounce_type")]
    public required string LastBounceType { get; set; }

    /// <summary>
    /// Total number of bounces for this contact
    /// </summary>
    [JsonPropertyName("bounces_count")]
    public required int BouncesCount { get; set; }

    /// <summary>
    /// Custom attribute name-value pairs
    /// </summary>
    [JsonPropertyName("custom_attributes")]
    public IEnumerable<CustomAttributesDataResponse> CustomAttributes { get; set; } =
        new List<CustomAttributesDataResponse>();

    /// <summary>
    /// Tags assigned to this contact
    /// </summary>
    [JsonPropertyName("tags")]
    public IEnumerable<string>? Tags { get; set; }

    /// <summary>
    /// Interests assigned to this contact
    /// </summary>
    [JsonPropertyName("interests")]
    public IEnumerable<string>? Interests { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
