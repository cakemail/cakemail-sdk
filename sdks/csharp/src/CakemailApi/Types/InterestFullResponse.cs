using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record InterestFullResponse
{
    /// <summary>
    /// Name of the interest
    /// </summary>
    [JsonPropertyName("name")]
    public required string Name { get; set; }

    /// <summary>
    /// URL-friendly alias for the interest
    /// </summary>
    [JsonPropertyName("alias")]
    public string? Alias { get; set; }

    /// <summary>
    /// Number of contacts with this interest
    /// </summary>
    [JsonPropertyName("usage")]
    public int? Usage { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
