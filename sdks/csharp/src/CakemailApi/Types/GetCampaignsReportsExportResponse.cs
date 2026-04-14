using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetCampaignsReportsExportResponse
{
    /// <summary>
    /// Export details
    /// </summary>
    [JsonPropertyName("data")]
    public required CampaignsReportsExportResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
