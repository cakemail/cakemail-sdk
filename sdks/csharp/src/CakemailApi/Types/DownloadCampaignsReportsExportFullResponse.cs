using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DownloadCampaignsReportsExportFullResponse
{
    /// <summary>
    /// Download URL expiration date (Unix time)
    /// </summary>
    [JsonPropertyName("expires_on")]
    public required int ExpiresOn { get; set; }

    /// <summary>
    /// Download URL
    /// </summary>
    [JsonPropertyName("url")]
    public required string Url { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
