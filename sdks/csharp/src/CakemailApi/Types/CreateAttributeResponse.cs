using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateAttributeResponse
{
    /// <summary>
    /// Name of the created custom attribute
    /// </summary>
    [JsonPropertyName("name")]
    public required string Name { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the attribute was created
    /// </summary>
    [JsonPropertyName("created")]
    public bool? Created { get; set; }

    /// <summary>
    /// Created custom attribute details
    /// </summary>
    [JsonPropertyName("data")]
    public required CustomAttributeFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
