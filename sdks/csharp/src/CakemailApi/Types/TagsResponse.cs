using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TagsResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of tags
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<TagFullResponse> Data { get; set; } = new List<TagFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
