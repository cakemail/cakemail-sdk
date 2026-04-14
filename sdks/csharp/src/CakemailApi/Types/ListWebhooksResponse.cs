using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListWebhooksResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of webhooks
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<Webhook> Data { get; set; } = new List<Webhook>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
