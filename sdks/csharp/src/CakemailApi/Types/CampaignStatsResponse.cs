using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignStatsResponse
{
    /// <summary>
    /// Campaign statistics
    /// </summary>
    [JsonPropertyName("data")]
    public required CampaignStatResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
