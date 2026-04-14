using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActivateMfaResponse
{
    /// <summary>
    /// MFA method id
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the MFA method was activated
    /// </summary>
    [JsonPropertyName("activated")]
    public bool? Activated { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
