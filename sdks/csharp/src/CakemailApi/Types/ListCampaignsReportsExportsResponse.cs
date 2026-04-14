using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListCampaignsReportsExportsResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of campaign report exports
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<CampaignsReportsExportResponse> Data { get; set; } =
        new List<CampaignsReportsExportResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
