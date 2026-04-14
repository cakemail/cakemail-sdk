using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DownloadCampaignLogExportResponse
{
    /// <summary>
    /// Download details
    /// </summary>
    [JsonPropertyName("data")]
    public required DownloadCampaignLogExportFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
