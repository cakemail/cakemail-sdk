using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AddInterestsToMultipleContactsResponse
{
    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether interests were added
    /// </summary>
    [JsonPropertyName("added")]
    public bool? Added { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
