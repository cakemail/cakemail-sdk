using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ArchiveWebhookResponse
{
    /// <summary>
    /// Unique identifier for the webhook
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("archived")]
    public bool? Archived { get; set; }

    /// <summary>
    /// Archived webhook details
    /// </summary>
    [JsonPropertyName("data")]
    public required Webhook Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
