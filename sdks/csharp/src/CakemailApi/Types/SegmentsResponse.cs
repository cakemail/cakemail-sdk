using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SegmentsResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of segments
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<SegmentFullResponse> Data { get; set; } = new List<SegmentFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
