using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record UnifiedPatchFormResponse
{
    /// <summary>
    /// ID of the updated form
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the form was updated
    /// </summary>
    [JsonPropertyName("updated")]
    public bool? Updated { get; set; }

    /// <summary>
    /// Updated form details
    /// </summary>
    [JsonPropertyName("data")]
    public required OneOf<FormFullResponse, EnhancedFormResponse> Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
