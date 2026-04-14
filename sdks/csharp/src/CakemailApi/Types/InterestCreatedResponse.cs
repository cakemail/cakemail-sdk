using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record InterestCreatedResponse
{
    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Created interest details
    /// </summary>
    [JsonPropertyName("data")]
    public required InterestFullResponse Data { get; set; }

    /// <summary>
    /// Whether the interest was created
    /// </summary>
    [JsonPropertyName("created")]
    public bool? Created { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
