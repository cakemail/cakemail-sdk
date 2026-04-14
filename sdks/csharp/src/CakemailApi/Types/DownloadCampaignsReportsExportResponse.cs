using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DownloadCampaignsReportsExportResponse
{
    /// <summary>
    /// Download details
    /// </summary>
    [JsonPropertyName("data")]
    public required DownloadCampaignsReportsExportFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
