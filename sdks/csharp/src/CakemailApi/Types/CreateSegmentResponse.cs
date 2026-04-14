using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateSegmentResponse
{
    /// <summary>
    /// Segment id
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the segment was created
    /// </summary>
    [JsonPropertyName("created")]
    public bool? Created { get; set; }

    /// <summary>
    /// Created segment details
    /// </summary>
    [JsonPropertyName("data")]
    public required SegmentFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
