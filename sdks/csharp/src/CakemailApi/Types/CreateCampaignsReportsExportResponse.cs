using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateCampaignsReportsExportResponse
{
    /// <summary>
    /// Created export details
    /// </summary>
    [JsonPropertyName("data")]
    public required CampaignsReportsExportResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
