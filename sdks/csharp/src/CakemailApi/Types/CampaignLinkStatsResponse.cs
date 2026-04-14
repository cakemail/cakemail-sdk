using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignLinkStatsResponse
{
    /// <summary>
    /// Link ID
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// The tracked URL
    /// </summary>
    [JsonPropertyName("link")]
    public required string Link { get; set; }

    /// <summary>
    /// Number of unique clicks
    /// </summary>
    [JsonPropertyName("unique")]
    public required int Unique { get; set; }

    /// <summary>
    /// Total number of clicks
    /// </summary>
    [JsonPropertyName("total")]
    public required int Total { get; set; }

    /// <summary>
    /// Unique click rate percentage
    /// </summary>
    [JsonPropertyName("unique_rate")]
    public required double UniqueRate { get; set; }

    /// <summary>
    /// Total click rate percentage
    /// </summary>
    [JsonPropertyName("total_rate")]
    public required double TotalRate { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
