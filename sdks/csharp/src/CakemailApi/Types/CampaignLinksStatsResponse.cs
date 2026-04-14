using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignLinksStatsResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// Link click statistics
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<CampaignLinkStatsResponse> Data { get; set; } =
        new List<CampaignLinkStatsResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
