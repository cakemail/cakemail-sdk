using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SegmentResponse
{
    /// <summary>
    /// Segment details
    /// </summary>
    [JsonPropertyName("data")]
    public required SegmentFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
