using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DeleteSuppressedEmailResponse
{
    /// <summary>
    /// Suppressed email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Whether the suppression was deleted
    /// </summary>
    [JsonPropertyName("deleted")]
    public bool? Deleted { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
