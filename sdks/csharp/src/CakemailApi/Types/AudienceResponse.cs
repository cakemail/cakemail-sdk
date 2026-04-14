using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AudienceResponse
{
    /// <summary>
    /// ID of the target list
    /// </summary>
    [JsonPropertyName("list_id")]
    public int? ListId { get; set; }

    /// <summary>
    /// List name
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// ID of the target segment
    /// </summary>
    [JsonPropertyName("segment_id")]
    public int? SegmentId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
