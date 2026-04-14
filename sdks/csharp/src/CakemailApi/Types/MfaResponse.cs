using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record MfaResponse
{
    /// <summary>
    /// MFA method id
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// MFA type
    /// </summary>
    [JsonPropertyName("type")]
    public required string Type { get; set; }

    /// <summary>
    /// MFA method description
    /// </summary>
    [JsonPropertyName("description")]
    public string? Description { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
