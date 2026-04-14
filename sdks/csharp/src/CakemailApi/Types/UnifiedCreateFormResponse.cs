using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record UnifiedCreateFormResponse
{
    /// <summary>
    /// ID of the created form
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the form was created
    /// </summary>
    [JsonPropertyName("created")]
    public bool? Created { get; set; }

    /// <summary>
    /// Created form details
    /// </summary>
    [JsonPropertyName("data")]
    public required OneOf<FormFullResponse, EnhancedFormResponse> Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
