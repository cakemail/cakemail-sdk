using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record WorkflowAudience
{
    [JsonPropertyName("list_id")]
    public required int ListId { get; set; }

    [JsonPropertyName("segment_id")]
    public int? SegmentId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
