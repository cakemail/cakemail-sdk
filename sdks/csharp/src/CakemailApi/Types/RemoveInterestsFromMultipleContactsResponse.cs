using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RemoveInterestsFromMultipleContactsResponse
{
    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether interests were removed
    /// </summary>
    [JsonPropertyName("removed")]
    public bool? Removed { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
