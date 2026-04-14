using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DownloadContactsExportResponse
{
    /// <summary>
    /// Download details
    /// </summary>
    [JsonPropertyName("data")]
    public required DownloadContactsExportFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
