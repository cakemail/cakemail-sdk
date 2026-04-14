using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateMfaResponse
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
    /// Whether the MFA method was created
    /// </summary>
    [JsonPropertyName("created")]
    public bool? Created { get; set; }

    /// <summary>
    /// Created MFA method details
    /// </summary>
    [JsonPropertyName("data")]
    public required NewTotpmfaResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
