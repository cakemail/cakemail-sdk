using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ChallengeResponseRequest
{
    [JsonPropertyName("challenge")]
    public required string Challenge { get; set; }

    /// <summary>
    /// Recovery code
    /// </summary>
    [JsonPropertyName("code")]
    public required string Code { get; set; }

    [JsonPropertyName("scopes")]
    public IEnumerable<Scope>? Scopes { get; set; }

    [JsonPropertyName("expiration_seconds")]
    public int? ExpirationSeconds { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
