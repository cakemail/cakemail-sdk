using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SegmentFullResponse
{
    /// <summary>
    /// Segment id
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Segment name
    /// </summary>
    [JsonPropertyName("name")]
    public required string Name { get; set; }

    /// <summary>
    /// SQL-like expression
    /// </summary>
    [JsonPropertyName("query")]
    public string? Query { get; set; }

    /// <summary>
    /// FIQL expression
    /// </summary>
    [JsonPropertyName("fiql")]
    public string? Fiql { get; set; }

    /// <summary>
    /// JSON expression
    /// </summary>
    [JsonPropertyName("json")]
    public object? Json { get; set; }

    /// <summary>
    /// Number of campaigns using this Segment
    /// </summary>
    [JsonPropertyName("campaigns_count")]
    public required int CampaignsCount { get; set; }

    /// <summary>
    /// Last used date (Unix time)
    /// </summary>
    [JsonPropertyName("last_used")]
    public required int LastUsed { get; set; }

    /// <summary>
    /// Creation date (Unix time)
    /// </summary>
    [JsonPropertyName("created_on")]
    public required int CreatedOn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
