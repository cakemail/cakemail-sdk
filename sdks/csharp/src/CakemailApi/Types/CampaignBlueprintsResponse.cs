using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignBlueprintsResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<CampaignBlueprintSummaryResponse> Data { get; set; } =
        new List<CampaignBlueprintSummaryResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
