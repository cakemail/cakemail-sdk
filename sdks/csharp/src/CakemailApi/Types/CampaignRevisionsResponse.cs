using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignRevisionsResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<CampaignRevision> Data { get; set; } = new List<CampaignRevision>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
