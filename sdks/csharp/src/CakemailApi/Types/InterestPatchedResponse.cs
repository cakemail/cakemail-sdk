using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record InterestPatchedResponse
{
    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Patched interest details
    /// </summary>
    [JsonPropertyName("data")]
    public required InterestFullResponse Data { get; set; }

    /// <summary>
    /// Whether the interest was patched
    /// </summary>
    [JsonPropertyName("patched")]
    public bool? Patched { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
