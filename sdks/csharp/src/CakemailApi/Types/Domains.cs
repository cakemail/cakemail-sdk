using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Domains
{
    /// <summary>
    /// Custom bounce domain for email delivery
    /// </summary>
    [JsonPropertyName("bounce")]
    public string? Bounce { get; set; }

    /// <summary>
    /// Custom domain for tracking links
    /// </summary>
    [JsonPropertyName("tracking")]
    public string? Tracking { get; set; }

    /// <summary>
    /// Custom domain for forward-to-a-friend links
    /// </summary>
    [JsonPropertyName("forward")]
    public string? Forward { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
