using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SuppressedEmailResponse
{
    /// <summary>
    /// Suppressed email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Source of the suppression
    /// </summary>
    [JsonPropertyName("source")]
    public string? Source { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
