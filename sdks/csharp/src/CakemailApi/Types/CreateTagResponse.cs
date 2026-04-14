using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateTagResponse
{
    /// <summary>
    /// Tag value
    /// </summary>
    [JsonPropertyName("tag")]
    public required string Tag { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the tag was created
    /// </summary>
    [JsonPropertyName("created")]
    public bool? Created { get; set; }

    /// <summary>
    /// Created tag details
    /// </summary>
    [JsonPropertyName("data")]
    public TagFullResponse? Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
