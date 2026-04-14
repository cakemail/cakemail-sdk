using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record WebhookResponse
{
    /// <summary>
    /// Unique identifier for the webhook
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Webhook signature configuration
    /// </summary>
    [JsonPropertyName("signature")]
    public required SignatureInfo Signature { get; set; }

    /// <summary>
    /// Webhook details
    /// </summary>
    [JsonPropertyName("data")]
    public required Webhook Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
