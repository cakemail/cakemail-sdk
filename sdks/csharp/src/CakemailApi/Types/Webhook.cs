using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Webhook
{
    [JsonPropertyName("id")]
    public string? Id { get; set; }

    [JsonPropertyName("status")]
    public WebhookStatus? Status { get; set; }

    [JsonPropertyName("event")]
    public EventType? Event { get; set; }

    [JsonPropertyName("url")]
    public string? Url { get; set; }

    [JsonPropertyName("archived_at")]
    public int? ArchivedAt { get; set; }

    [JsonPropertyName("rate_limit")]
    public int? RateLimit { get; set; }

    [JsonPropertyName("rate_limit_period")]
    public RateLimitPeriod? RateLimitPeriod { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
