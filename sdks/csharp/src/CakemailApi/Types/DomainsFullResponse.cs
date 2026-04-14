using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DomainsFullResponse
{
    /// <summary>
    /// Authentication domain
    /// </summary>
    [JsonPropertyName("auth")]
    public required string Auth { get; set; }

    /// <summary>
    /// Bounce handling domain
    /// </summary>
    [JsonPropertyName("bounce")]
    public required string Bounce { get; set; }

    /// <summary>
    /// DKIM signing domain
    /// </summary>
    [JsonPropertyName("dkim")]
    public required string Dkim { get; set; }

    /// <summary>
    /// Link tracking domain
    /// </summary>
    [JsonPropertyName("tracking")]
    public required string Tracking { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
