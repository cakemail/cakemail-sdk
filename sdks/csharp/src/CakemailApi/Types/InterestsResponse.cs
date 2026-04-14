using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record InterestsResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of interests
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<InterestFullResponse> Data { get; set; } = new List<InterestFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
