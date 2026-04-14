using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateWebhookResponse
{
    /// <summary>
    /// Unique identifier for the webhook
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Created webhook details
    /// </summary>
    [JsonPropertyName("data")]
    public required Webhook Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
