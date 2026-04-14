using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DownloadSuppressedEmailsExportResponse
{
    /// <summary>
    /// Download details
    /// </summary>
    [JsonPropertyName("data")]
    public required DownloadSuppressedEmailsExportFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
