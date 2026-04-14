using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignsResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<CampaignSummaryResponse> Data { get; set; } =
        new List<CampaignSummaryResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
