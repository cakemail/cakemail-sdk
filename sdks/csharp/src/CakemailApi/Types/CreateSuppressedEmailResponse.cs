using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateSuppressedEmailResponse
{
    /// <summary>
    /// Suppressed email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Whether the suppression was created
    /// </summary>
    [JsonPropertyName("created")]
    public bool? Created { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
