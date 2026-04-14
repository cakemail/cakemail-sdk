using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignLogExportsResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of campaign log exports
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<CampaignLogExportFullResponse> Data { get; set; } =
        new List<CampaignLogExportFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
