using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Audience
{
    /// <summary>
    /// ID of the contact list to send to
    /// </summary>
    [JsonPropertyName("list_id")]
    public int? ListId { get; set; }

    /// <summary>
    /// ID of the segment to send to
    /// </summary>
    [JsonPropertyName("segment_id")]
    public int? SegmentId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
