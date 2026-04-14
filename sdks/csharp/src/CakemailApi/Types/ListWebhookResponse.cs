using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListWebhookResponse
{
    /// <summary>
    /// Webhook endpoint URL
    /// </summary>
    [JsonPropertyName("url")]
    public string? Url { get; set; }

    /// <summary>
    /// Events that trigger the webhook
    /// </summary>
    [JsonPropertyName("actions")]
    public IEnumerable<ListWebhookAction>? Actions { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
