using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ResendConfirmationEmailResponse
{
    /// <summary>
    /// Unique identifier of the sender
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Whether the confirmation email was resent
    /// </summary>
    [JsonPropertyName("resent")]
    public bool? Resent { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
